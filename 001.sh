cat > $T/v.patch <<'PP'
diff --git a/apps/business-app/components/product-sheet.tsx b/apps/business-app/components/product-sheet.tsx
index 8bd2d76..0c02220 100644
--- a/apps/business-app/components/product-sheet.tsx
+++ b/apps/business-app/components/product-sheet.tsx
@@ -59,14 +59,8 @@ import {
 import { money } from "../lib/admin";
 import { newAttemptId } from "../hooks/use-attempt";
 import { MOVEMENT_PATH, movementErrorMessage } from "../lib/inventory-movements";
-import { mayBeSaved } from "../lib/network";
-import {
-  stepUnits,
-  stockChanges,
-  unitsText,
-  type StockChange,
-  type StockDrafts,
-} from "../lib/stock-edit";
+import { isNetworkError } from "../lib/network";
+import { stepUnits, stockChanges, unitsText, type StockDrafts } from "../lib/stock-edit";
 import type { VariantDiscount } from "../lib/product-discounts";
 import type { ProductMediaUpdate } from "../lib/product-media";
 import { productStatusLabel } from "../lib/status-labels";
@@ -140,31 +134,19 @@ export function ProductSheet({
   const [neighbours, setNeighbours] = useState(false);
   const editor = useRef<EditorHandle | null>(null);
   const scroller = useRef<ScrollView>(null);
-  /** The pages are really on the open product: until then their position says nothing. */
-  const arrived = useRef(false);
+  /** Width of the pages last placed. */
+  const placed = useRef(0);
   /** Where an arrow is taking us: what goes past meanwhile is not a stop. */
   const heading = useRef<ReturnType<typeof setTimeout> | null>(null);
   const index = items.findIndex(({ id }) => id === openId);
   const item = items[index];
 
-  const at = useRef(index);
-  at.current = index;
-  // Only when the pages change size or number; moving between them scrolls by itself. Android may
-  // drop the order if it comes before the pages are laid out, and the sheet would stay on the
-  // first product under the title of another one: it is repeated until it gets there.
-  useLayoutEffect(() => {
-    if (!width || at.current < 0) return;
-    const place = () => scroller.current?.scrollTo({ x: at.current * width, animated: false });
-    arrived.current = at.current === 0;
-    place();
-    let tries = 0;
-    const timer = setInterval(() => {
-      if ((tries += 1) > 40) arrived.current = true;
-      if (arrived.current) clearInterval(timer);
-      else place();
-    }, 150);
-    return () => clearInterval(timer);
-  }, [width, items.length]);
+  const place = () => {
+    if (width && index >= 0) scroller.current?.scrollTo({ x: index * width, animated: false });
+  };
+  // Only when the pages change size or number; moving between them scrolls by itself.
+  // eslint-disable-next-line react-hooks/exhaustive-deps
+  useLayoutEffect(place, [width, items.length]);
   useEffect(
     () => () => {
       if (heading.current) clearTimeout(heading.current);
@@ -176,7 +158,6 @@ export function ProductSheet({
     const next = items[index + step];
     if (!next || !width || hold) return;
     if (heading.current) clearTimeout(heading.current);
-    arrived.current = true;
     heading.current = setTimeout(() => (heading.current = null), 700);
     scroller.current?.scrollTo({ x: (index + step) * width, animated: !reduced });
     onMove(next.id);
@@ -185,12 +166,7 @@ export function ProductSheet({
   function onScroll({ nativeEvent }: NativeSyntheticEvent<NativeScrollEvent>) {
     const { contentOffset, layoutMeasurement } = nativeEvent;
     // While the sheet changes size the offset still belongs to the old one.
-    if (Math.abs(layoutMeasurement.width - width) > 1) return;
-    if (!arrived.current) {
-      arrived.current = Math.abs(contentOffset.x - index * width) < 2;
-      return;
-    }
-    if (hold || heading.current) return;
+    if (hold || heading.current || Math.abs(layoutMeasurement.width - width) > 1) return;
     const next = items[Math.round(contentOffset.x / width)];
     if (next && next.id !== openId) onMove(next.id);
   }
@@ -242,11 +218,17 @@ export function ProductSheet({
           keyboardShouldPersistTaps="handled"
           scrollEventThrottle={16}
           onLayout={({ nativeEvent }) => setWidth(nativeEvent.layout.width)}
+          // Android only accepts a position once the pages exist.
+          onContentSizeChange={(size) => {
+            if (Math.abs(size - width * items.length) < 2 && placed.current !== size) {
+              placed.current = size;
+              place();
+            }
+          }}
           onScroll={onScroll}
           onScrollBeginDrag={() => {
             if (heading.current) clearTimeout(heading.current);
             heading.current = null;
-            arrived.current = true;
           }}
           style={styles.flex}
         >
@@ -258,8 +240,6 @@ export function ProductSheet({
                     key={product.id}
                     // Out of sight, but not of the keyboard nor of a screen reader.
                     aria-hidden={!active}
-                    // Nothing can be written in a product that is not the one of the title.
-                    pointerEvents={active ? "auto" : "none"}
                     ref={(node) => setInert(node, !active)}
                     style={{ width }}
                   >
@@ -384,11 +364,6 @@ function ProductPage({
   const [revision, setRevision] = useState(0);
   /** Null while it comes; `undefined` parts are read by each block on its own. */
   const [details, setDetails] = useState<ProductDetails | null>(null);
-  /**
-   * The movement whose answer was lost: it may be saved or not, so nothing else is counted until
-   * that same one is sent again, with its same mark, or the sheet reads the stock again.
-   */
-  const [unsure, setUnsure] = useState<(StockChange & { request_id: string }) | null>(null);
   const [stockDrafts, setStockDrafts] = useState<StockDrafts>({});
   const [reading, setReading] = useState<"loading" | "ready" | "failed">("loading");
 
@@ -411,7 +386,9 @@ function ProductPage({
   const known = sale ?? undefined;
   const dirty = changedBrand || hasEdits(item, edit, known) || adding;
   const movements = canStock && !editing ? stockChanges(sale ?? [], stockDrafts) : [];
-  const counting = movements.length > 0 || unsure !== null;
+  const counting = movements.length > 0;
+  /** One mark per movement: sending it again after losing the answer does not count it twice. */
+  const attempts = useRef(new Map<string, string>());
   const priced = (sale ?? []).filter((row) => row.price != null).length;
 
   useEffect(() => {
@@ -474,7 +451,8 @@ function ProductPage({
       busy: saving || mediaBusy,
       dirty: editing ? dirty : counting,
       discard: () => {
-        dropStock();
+        setError("");
+        setStockDrafts({});
         setEditing(false);
       },
     };
@@ -532,58 +510,46 @@ function ProductPage({
   }
 
   async function saveStock() {
-    if (submitting.current) return;
+    if (submitting.current || !movements.length) return;
     submitting.current = true;
     setSaving(true);
     setError("");
     setNotice("");
-    const queue = [
-      ...(unsure ? [unsure] : []),
-      ...movements
-        .filter(({ variant_id }) => variant_id !== unsure?.variant_id)
-        .map((change) => ({ ...change, request_id: newAttemptId() })),
-    ];
     let saved = 0;
-    let lost: typeof unsure = null;
     try {
-      for (const change of queue) {
-        const { variant_id, ...movement } = change;
-        lost = change;
-        await request(MOVEMENT_PATH, "POST", {
-          ...movement,
-          reason: "Desde la ficha del producto",
-        });
-        lost = null;
+      for (const { variant_id, ...movement } of movements) {
+        const body = { ...movement, reason: "Desde la ficha del producto" };
+        const key = JSON.stringify(body);
+        if (!attempts.current.has(key)) attempts.current.set(key, newAttemptId());
+        await request(MOVEMENT_PATH, "POST", { ...body, request_id: attempts.current.get(key) });
+        attempts.current.delete(key);
         saved += 1;
+        // Each one as it is saved: if the next fails, this one is not sent again.
+        const units = movement.type === "alta" ? movement.quantity : -movement.quantity;
+        setSale(
+          (rows) =>
+            rows?.map((row) =>
+              row.variant_id === variant_id
+                ? { ...row, available: Math.max(0, (row.available ?? 0) + units) }
+                : row,
+            ) ?? null,
+        );
         setStockDrafts(({ [variant_id]: _, ...rest }) => rest);
       }
       setNotice("Existencias guardadas.");
     } catch (cause) {
-      if (!mayBeSaved(cause)) lost = null;
       setError(
-        lost
-          ? "No sabemos si se guardó. Pulsa «Reintentar»: no se contará dos veces."
+        isNetworkError(cause)
+          ? "No sabemos si se guardó. Cuando vuelva la conexión, pulsa otra vez: no se contará dos veces."
           : movementErrorMessage(cause, "No se pudieron guardar las existencias."),
       );
     } finally {
       submitting.current = false;
       setSaving(false);
-      setUnsure(lost);
-      // What there is now, also if something was sold meanwhile or the server refused it.
-      if (!lost) setRevision((count) => count + 1);
       if (saved) onApplied();
     }
   }
 
-  /** Leaves the units as they are in the store, read again if one movement was left in doubt. */
-  function dropStock() {
-    setError("");
-    setStockDrafts({});
-    if (!unsure) return;
-    setUnsure(null);
-    setRevision((count) => count + 1);
-  }
-
   async function publish() {
     if (submitting.current) return;
     submitting.current = true;
@@ -643,11 +609,17 @@ function ProductPage({
               </Text>
             ) : null}
             <View style={styles.footerActions}>
-              <Button title="Cancelar" variant="secondary" disabled={saving} onPress={dropStock} />
               <Button
-                title={unsure ? "Reintentar" : "Guardar existencias"}
-                // Counting from a number that is being read again would add from an old one.
-                disabled={!unsure && reading !== "ready"}
+                title="Cancelar"
+                variant="secondary"
+                disabled={saving}
+                onPress={() => {
+                  setError("");
+                  setStockDrafts({});
+                }}
+              />
+              <Button
+                title="Guardar existencias"
                 loading={saving}
                 onPress={() => void saveStock()}
                 style={styles.flex}
@@ -799,7 +771,6 @@ function ProductPage({
               sale={sale?.find((row) => row.variant_id === variant.id)}
               canSell={canSell}
               canStock={canStock}
-              counted={reading === "ready" && !unsure}
               units={stockDrafts[variant.id]}
               onUnits={(units) => setStockDrafts((all) => ({ ...all, [variant.id]: units }))}
               saleDraft={saleDrafts[variant.id]}
@@ -888,7 +859,6 @@ function VariantRow({
   sale,
   canSell,
   canStock,
-  counted,
   units,
   onUnits,
   saleDraft,
@@ -905,8 +875,6 @@ function VariantRow({
   sale?: VariantSale;
   canSell: boolean;
   canStock: boolean;
-  /** Its number is the one in the store right now, so it can be changed. */
-  counted: boolean;
   /** Units written and not saved yet. */
   units?: string;
   onUnits: (units: string) => void;
@@ -985,14 +953,14 @@ function VariantRow({
           <UnitsButton
             icon="minus"
             label={`Quitar una unidad de ${name}`}
-            disabled={disabled || !counted || Number(units || sale.available) <= 0}
+            disabled={disabled || Number(units || sale.available) <= 0}
             onPress={() => onUnits(stepUnits(units, sale.available!, -1))}
           />
           <TextInput
             accessibilityLabel={`Existencias de ${name}`}
             value={units ?? String(sale.available)}
             onChangeText={(text) => onUnits(unitsText(text))}
-            editable={!disabled && counted}
+            editable={!disabled}
             selectTextOnFocus
             keyboardType="number-pad"
             inputMode="numeric"
@@ -1007,7 +975,7 @@ function VariantRow({
           <UnitsButton
             icon="plus"
             label={`Añadir una unidad de ${name}`}
-            disabled={disabled || !counted}
+            disabled={disabled}
             onPress={() => onUnits(stepUnits(units, sale.available!, 1))}
           />
         </View>
diff --git a/apps/business-app/lib/network.ts b/apps/business-app/lib/network.ts
index bdc75d3..e99698b 100644
--- a/apps/business-app/lib/network.ts
+++ b/apps/business-app/lib/network.ts
@@ -35,12 +35,3 @@ export function withTimeout<T>(run: Promise<T>, ms: number): Promise<T> {
   });
   return Promise.race([run, limit]).finally(() => clearTimeout(timer));
 }
-
-/**
- * Whether a write that failed may be saved all the same: its answer never came, or came from a
- * server that broke or gave up halfway. A refusal (4xx) is certain.
- */
-export function mayBeSaved(cause: unknown): boolean {
-  const status = (cause as { status?: unknown } | null)?.status;
-  return isNetworkError(cause) || typeof status !== "number" || status === 408 || status >= 500;
-}
diff --git a/apps/business-app/test/network.test.mjs b/apps/business-app/test/network.test.mjs
index 3a8204a..524b1fc 100644
--- a/apps/business-app/test/network.test.mjs
+++ b/apps/business-app/test/network.test.mjs
@@ -1,6 +1,6 @@
 import assert from "node:assert/strict";
 import test from "node:test";
-import { isNetworkError, mayBeSaved, withNetworkRetry } from "../lib/network.ts";
+import { isNetworkError, withNetworkRetry } from "../lib/network.ts";
 
 test("only failures without an HTTP answer count as network errors", () => {
   assert.equal(isNetworkError(new TypeError("Network request failed")), true);
@@ -56,17 +56,3 @@ test("gives up after the last delay and never retries server answers", async ()
   );
   assert.equal(calls, 1);
 });
-
-test("a write is in doubt without an answer or with a broken server, never after a refusal", () => {
-  const answered = (status) => Object.assign(new Error("x"), { status });
-  for (const cause of [
-    new TypeError("Network request failed"),
-    new Error("x"),
-    null,
-    answered(502),
-    answered(408),
-  ])
-    assert.equal(mayBeSaved(cause), true);
-  for (const status of [400, 401, 403, 404, 409, 429])
-    assert.equal(mayBeSaved(answered(status)), false);
-});
PP
bash "$LAB/agestyles/lab/rehacer.sh" business $T/v.patch 2>&1 | tail -3

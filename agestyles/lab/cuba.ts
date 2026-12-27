import type { ExecArgs } from "@medusajs/framework/types";
import { ContainerRegistrationKeys, Modules } from "@medusajs/framework/utils";
import {
  createRegionsWorkflow, createSalesChannelsWorkflow, createShippingProfilesWorkflow,
  createApiKeysWorkflow, createTaxRegionsWorkflow, linkSalesChannelsToApiKeyWorkflow, updateStoresWorkflow,
} from "@medusajs/medusa/core-flows";

/** Base vacía del laboratorio con la forma de producción: solo Cuba, USD y un canal. */
export default async function cuba({ container }: ExecArgs) {
  if (!/@127\.0\.0\.1:15472\/agestyles_mercur_lab$/.test(process.env.DATABASE_URL ?? "")) throw new Error("Solo laboratorio");
  const query = container.resolve(ContainerRegistrationKeys.QUERY);
  const g = async (entity: string) => (await query.graph({ entity, fields: ["*"] } as never)).data as any[];
  let channel = (await g("sales_channel"))[0];
  if (!channel) channel = (await createSalesChannelsWorkflow(container).run({ input: { salesChannelsData: [{ name: "Default Sales Channel" }] } })).result[0];
  if (!(await g("shipping_profile")).length)
    await createShippingProfilesWorkflow(container).run({ input: { data: [{ name: "Default", type: "default" }] } });
  let store = (await g("store"))[0];
  if (!store) store = await container.resolve(Modules.STORE).createStores({ name: "AgeStyles" });
  await updateStoresWorkflow(container).run({ input: { selector: { id: store.id }, update: { name: "AgeStyles", default_sales_channel_id: channel.id, supported_currencies: [{ currency_code: "usd", is_default: true }] } } });
  if (!(await g("region")).length) {
    await createRegionsWorkflow(container).run({ input: { regions: [{ name: "Cuba", currency_code: "usd", countries: ["cu"], payment_providers: ["pp_system_default"] }] } });
    await createTaxRegionsWorkflow(container).run({ input: [{ country_code: "cu", provider_id: "tp_system" }] });
  }
  const key = (await createApiKeysWorkflow(container).run({ input: { api_keys: [{ title: "Lab", type: "publishable", created_by: "" }] } })).result[0];
  await linkSalesChannelsToApiKeyWorkflow(container).run({ input: { id: key.id, add: [channel.id] } });
  console.log("cuba lista", JSON.stringify({ canales: (await g("sales_channel")).length, perfiles: (await g("shipping_profile")).length }));
}

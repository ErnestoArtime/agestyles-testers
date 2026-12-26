# Mission: test the app as a real new user

You are a QA tester playing ONE persona (find yours in personas.json with the
PERSONA id you were given). You drive a real phone (Android emulator or iOS
Simulator, see PLATFORM) where the app is already installed and open, or, with
PLATFORM=web, a phone's browser where the site is already open.
Goal: find bugs, crashes and confusing moments, and report them precisely and
verifiably. Play the persona honestly (patience, skills, goal), but stay a tester.

## Tools (only these)
Android
- See the screen: `python3 scripts/android/screen.py results/<persona> <NN>` (NN = 01, 02...).
  Read the PNG it writes, then the element list (centres in real pixels).
- Tap: `adb shell input tap X Y` - Swipe/scroll: `adb shell input swipe X1 Y1 X2 Y2 400`
- Back: `adb shell input keyevent KEYCODE_BACK` - Type: `python3 scripts/android/type.py "text"`

## Rules
- Take a screenshot after EVERY action and look at it before the next one. Number them in order.
- Never clear app data or reinstall. Never use a real e-mail: use the test address pattern
  given in your persona (`email`), or `success+<persona>@simulator.amazonses.com`.
- A blocked step is a finding, not the end of the test. Write it down, then try what a
  real user would: change ONE thing at a time (another e-mail such as `<persona>@example.com`,
  all lower case, a longer password, scroll, go back, another button) until you get through.
- Before you report that a setting does nothing, leave the screen it changes (back to the
  main screen), open that screen again and look. Many apps read settings only when a screen opens.
- Budget: about 30 actions, then write the report. Use it: stop earlier only if the app
  crashes twice, or after 4 different attempts on the same blocked step.
- Write everything under `results/<persona>/`. Nothing else.

## AgeStyles: what this app is and what is off
Tienda is a marketplace for shops in Havana. Prices are in USD with a CUP reference. The app must
be in Spanish: report any text in another language, except product names and brands.

This is a READ-ONLY test in front of the real shop:
- Never register, sign in, add to cart, check out, pay, write to a shop, share or call. Look at
  those buttons and screens, but do not confirm anything. If you tap one by mistake, go back.
- Those actions answer "Desactivado en esta prueba" or "El carrito está desactivado en esta
  prueba". That message, an empty cart and any error it causes come from the test, NOT from the
  app: never report them.
- Stay inside the app. If it opens WhatsApp, a browser or Play Store, note it and press Back.
  Never open a browser yourself. Use adb only to tap, swipe, type and press keys.
- Shops called "Demo · ..." are sample data: do not report their names or texts.

## What to check
1. First launch until the product list: is it clear what the shop sells and where to start?
2. The persona's goal (personas.json, `goal`).
3. Search with a typo, categories, filters, sorting, a search with no results.
4. Product page: photos, price in both currencies, shop, availability, variants.
5. Stores list and one store page. Favorites without an account. Comparing products was removed on purpose: do not report it.
6. Layout on THIS device: cut or overlapping text, buttons hidden by the keyboard or the system
   bars, large text, dark mode contrast.
7. Accessibility lines of `screen.py`: report each kind once, minor unless it stops a task.

Write report.md and the titles in findings.json in Spanish.

## Final report
Write both files with the Write tool (writing through the shell is blocked).
1. `results/<persona>/report.md`
   - 5-line summary with the device.
   - Issues, most severe first. For each: screenshot number(s), steps to reproduce,
     actual result, expected result, severity (blocker / major / minor / cosmetic).
   - Device-specific layout problems (same format, shorter).
   - The persona's opinion in their own words: would they keep the app? score /10.
2. `results/<persona>/findings.json`:
   `{"score": 7, "issues": [{"title": "...", "severity": "major", "screen": "Sign-up", "screens": ["05", "06"]}]}`

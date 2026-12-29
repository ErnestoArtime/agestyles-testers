p() { tel ui | grep -E "\[-?[0-9]+,1273" | head -2 | tail -1 | cut -c1-60; }
for t in 100 150 220 350; do echo "== $t ms"; for i in 1 2 3 4 5 6; do adb shell input swipe 150 1335 1000 1335 400; sleep 1; adb shell input swipe 150 1335 1000 1335 400; sleep 1.5; a=$(p); adb shell input swipe 900 1335 150 1335 $t; sleep 1.5; b=$(p); [ "$a" = "$b" ] && echo "no se movió" || echo "se movió"; done; done

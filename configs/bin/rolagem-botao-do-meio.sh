#!/bin/bash
# Segurar a rodinha e mover o mouse rola a página (em qualquer programa).
for id in $(xinput list --id-only); do
  if xinput list-props "$id" 2>/dev/null | grep -q "libinput Scroll Methods Available.*1$"; then
    xinput set-prop "$id" "libinput Scroll Method Enabled" 0 0 1 2>/dev/null
    xinput set-prop "$id" "libinput Button Scrolling Button" 2 2>/dev/null
  fi
done

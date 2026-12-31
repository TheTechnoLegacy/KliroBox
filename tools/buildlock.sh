#!/bin/bash
# Rebuilds the lock screen, glow pad and assistant classes (run from anywhere).
set -e
cd "$(dirname "$0")/.."
J=java/com/techno/technoui
tools/buildjava.sh $J/themes/*/lockscreen/*.java $J/themes/*/glowpad/*.java $J/themes/*/assist/*.java \
  $J/themes/common/util/*.java $J/settings/interfaces/LockWidgetsActivity.java $J/settings/interfaces/PatternSetupActivity.java

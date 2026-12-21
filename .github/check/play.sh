#!/bin/bash
# Starts the downloaded game in game/ without a window and lets play.gd play both games with computers. Fails if the
# game did not finish them, ended badly, or wrote an error to its log.
DRIVER="$PWD/.github/check/play.gd"
if [ "$RUNNER_OS" = "Windows" ]; then
	EXE="game/DEAD ANGLE/DEAD ANGLE.exe"; CFG="game/DEAD ANGLE/override.cfg"
	DATA="$(cygpath -u "$APPDATA")/Godot/app_userdata/DEAD ANGLE"; DRIVER="$(cygpath -m "$DRIVER")"
else
	EXE="game/DEAD ANGLE/DEAD ANGLE.app/Contents/MacOS/DEAD ANGLE"; CFG="game/DEAD ANGLE/DEAD ANGLE.app/Contents/MacOS/override.cfg"
	DATA="$HOME/Library/Application Support/Godot/app_userdata/DEAD ANGLE"
fi
printf '[autoload]\nPlayCheck="*%s"\n' "$DRIVER" > "$CFG"
"$EXE" --headless > run.txt 2>&1
CODE=$?
echo "The game ended with code $CODE."
cat "$DATA/check.txt" 2>/dev/null || echo "No check.txt: the game never got to play."
echo "Errors in its logs:"; grep -h "ERROR" "$DATA"/logs/*.log || echo "none"
[ "$CODE" = 0 ] && grep -q "CHECK done" "$DATA/check.txt" 2>/dev/null && ! grep -q -h "ERROR" "$DATA"/logs/*.log

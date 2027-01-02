#!/bin/bash
cd "$(dirname "$0")" || exit 1
rm -rf ~/.config/quickshell/Ui
cp -r $(pwd) ~/.config/quickshell/Ui
export QML_IMPORT_PATH="$HOME/.config/quickshell:${QML_IMPORT_PATH}"
echo "Copied! Running demo at ~/quickpieces/demo.qml..."
quickshell -p ~/quickpieces/demo.qml

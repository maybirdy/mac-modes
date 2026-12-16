#!/bin/bash
chmod +x ~/mac-modes/switch-mode.sh
grep -qxF 'alias workmode="~/mac-modes/switch-mode.sh work"' ~/.zshrc || echo 'alias workmode="~/mac-modes/switch-mode.sh work"' >> ~/.zshrc
grep -qxF 'alias classicmode="~/mac-modes/switch-mode.sh classic"' ~/.zshrc || echo 'alias classicmode="~/mac-modes/switch-mode.sh classic"' >> ~/.zshrc
echo "Installed! Restart Terminal or run: source ~/.zshrc"

# The agent lab (satchel lab/README.md): every Pi it starts runs with --no-extensions, so the
# pi-claude provider (an extension, pinned in dot_pi/agent/modify_settings.json) is named here.
set -gx HERDR_PI_LAB_PROVIDERS $HOME/.pi/agent/npm/node_modules/@vanillagreen/pi-claude-bridge

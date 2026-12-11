const vscode = require('vscode');
const path = require('path');

function activate(context) {
    const cspell = vscode.extensions.getExtension('streetsidesoftware.code-spell-checker');
    if (cspell) {
        cspell.activate().then((api) => {
            if (api && api.registerConfig) {
                api.registerConfig(path.join(context.extensionPath, 'cspell-ext.json'));
            }
        });
    }
}

function deactivate() {}

module.exports = { activate, deactivate };

# BlockBunker

![BlockBunker vault setup screen, Crimson Alert theme (demo recovery key)](docs/vault-setup.png)

Offline, single-file crypto wallet organizer. Track wallet seed phrases, public addresses, and mining rig logins in your browser, with color themes, animated backgrounds, and JSON/TXT export and import. No server, no accounts, nothing uploaded.

## Features
- **Seed-phrase wallets:** store phrases with names, tags, dates and notes. It flags duplicates, name conflicts and likely typos, and can mark wallets as active or legacy.
- **Public addresses and mining rig logins** in their own sections.
- **Master password gate** with a 12-word vault recovery key or a security question as a backup.
- **Themes and backgrounds:** Amber Bunker, Cyber Emerald, Cobalt Cold-Storage, Crimson Alert and Bullion Gold.
- **Export and import** as JSON or TXT, plus a "Recover Data" undo after clearing the vault.

## Use it
1. Download **BlockBunker_Vault_Shareable.html** from the [latest release](https://github.com/Pnipper/BlockBunker/releases/latest).
2. Open it in your browser. It works offline, straight from the file.
3. Set a master password and save your 12-word recovery key somewhere safe.

## Install on Umbrel
BlockBunker is also available as an Umbrel community app. This repo doubles as the app store.

1. On your Umbrel, open the **App Store**.
2. Click the **⋯** menu (top-right) and choose **Community App Stores**.
3. Paste this address and click **Add**:
   ```
   https://github.com/Pnipper/BlockBunker
   ```
4. Open the **CryptoPounder** store, find **BlockBunker** and click **Install**.

## ⚠️ Security note
The master password locks the BlockBunker screen, but the vault data itself is saved **unencrypted** in your browser's local storage. Anyone with access to your computer's browser profile, or a malicious browser extension, could read it.
- Use it on a computer only you use, with a browser profile that has no untrusted extensions.
- Keep real-money seed phrases backed up offline too (on paper or metal), not only here.
- To leave nothing behind in the browser, turn off auto-save and use JSON export and import instead.

## License

MIT. See [LICENSE](LICENSE).

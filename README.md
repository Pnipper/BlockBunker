# BlockBunker

![BlockBunker vault setup screen, Crimson Alert theme (demo recovery key)](docs/vault-setup.png)

Offline, single-file crypto wallet organizer. Track wallet seed phrases, public addresses, and mining rig logins in your browser, with color themes, animated backgrounds, and JSON/TXT export and import. No server, no accounts, nothing uploaded.

## Features
- **Wallets:** store seed phrases with names, tags, dates and notes, and mark wallets as active or legacy. The seed phrase is optional, for card wallets like Tangem. One seed shared by several coins is tagged as a shared seed, and true duplicates, name conflicts and likely typos are flagged.
- **Several addresses per wallet,** one per coin, shown on the wallet and on the Addresses tab.
- **Public addresses and mining rig logins** in their own sections.
- **Scan address QR codes** with your webcam (hold up your phone's wallet receive screen) or from a photo or screenshot. Payment links like `bitcoin:...?amount=` are cleaned to the plain address, and seed-phrase QR codes are refused.
- **Encrypted vault:** everything saved in the browser is encrypted with AES-256, using a key that only your master password, 12-word recovery key or security answer can unlock.
- **Auto-lock** after 10 idle minutes, and secrets copied to the clipboard are cleared after 30 seconds.
- **Themes and backgrounds:** Amber Bunker, Cyber Emerald, Cobalt Cold-Storage, Crimson Alert and Bullion Gold.
- **Encrypted backups** you can import on another computer with your master password, a readable TXT export, and a "Recover Data" undo after clearing the vault.

## Use it
1. Download **BlockBunker.zip** from the [latest release](https://github.com/Pnipper/BlockBunker/releases/latest) and unzip it to a folder you'll keep (for example Documents).
2. On Windows, double-click **Create Desktop Shortcut.bat** for a desktop shortcut with the BlockBunker logo. Or just open **BlockBunker_Vault_Shareable.html** in your browser. It works offline, straight from the file.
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

## Security
**How your data is protected**
- Wallets, addresses, mining logins and the "Recover Data" copy are encrypted (AES-256-CTR with an HMAC-SHA256 check, keys from PBKDF2-SHA256 at 600,000 rounds). Nothing readable is stored, and the recovery key isn't stored in plain text either.
- Changed or damaged vault data is detected and never shown or saved over.
- The page is blocked from contacting any server, so even injected code couldn't send your phrases anywhere. Text you enter or import is always shown as text, never run as code.
- Spellcheck and autofill are off in every field, so phrases don't go to online spellcheck services or into the browser's saved form history.
- Locking (or auto-lock) wipes the decrypted entries, including anything half-typed, from the page.
- It refuses to run inside another web page, which stops click-jacking tricks.

**What it can't protect against**
- Malware or a keylogger on your computer, or a malicious browser extension reading the page while the vault is unlocked. Use a browser profile with no untrusted extensions.
- A weak master password or an easy-to-guess security answer. Someone who copies your browser data can try guesses offline, so pick a long password and an answer that isn't public.
- The readable .TXT export and the recovery-key file aren't encrypted. Print or move them somewhere safe, then delete them.
- Windows clipboard history (Win+V) can keep copies of anything you copy. Turn it off if you copy seed phrases.
- On Umbrel the page is served over plain http on your home network. Someone already on your network could swap in a fake page. Use Umbrel only on a network you trust, or use the downloaded file.
- Always keep real-money seed phrases backed up offline too (on paper or metal).

## License

MIT. See [LICENSE](LICENSE).

QR scanning uses [jsQR](https://github.com/cozmo/jsQR) by Cosmo Wolfe, bundled unchanged under the Apache License 2.0 (see [LICENSE-jsQR.txt](LICENSE-jsQR.txt)).

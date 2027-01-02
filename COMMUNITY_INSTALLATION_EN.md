# Installing Utility to me Community

[Deutsche Fassung](COMMUNITY_INSTALLATION.md)

Utility to me is free and only available as a community build. It is ad hoc signed and not notarized by Apple, so macOS
shows a security warning the first time you open it.

Requirements: a Mac with Apple silicon and macOS 14 or later.

## Check the download

1. From the same [GitHub release](https://github.com/Hank1210/utility-to-me/releases), download the zip file
   `Utility-to-me-<version>-Community-macOS.zip` and the `.sha256` file with the same name.
2. Open Terminal, go to the download folder and check the archive, for example for 1.2.0:

   ```sh
   cd ~/Downloads
   shasum -a 256 -c Utility-to-me-1.2.0-Community-macOS.zip.sha256
   ```

3. Terminal must report `OK`. Do not install the app if the check fails.

## Install

1. Unpack the zip file.
2. Drag "Utility to me" into the Applications folder.
3. Double-click the app. macOS blocks it the first time; the next section shows what to do.

## If macOS does not open the app

The first time you open the app, macOS usually shows this message:

> Apple could not verify "Utility to me" is free of malware that may harm your Mac or compromise your privacy.

This does not mean that malware was found. Apple has not checked the app because it is not notarized. To open it anyway:

1. Click "Done" in the message, not "Move to Trash".
2. Open System Settings → Privacy & Security and scroll down to "Security".
3. Next to the note about "Utility to me", click "Open Anyway" and confirm with your password or Touch ID.
4. If the message appears again, click "Open Anyway" there.

On macOS 14 there is a shorter way: in Applications, Control-click "Utility to me", choose "Open" and confirm with "Open"
again.

Only allow the app if you downloaded it from the project's GitHub page and the checksum matches.

## First start

Choose a tool in the start window. It opens as its own app with its own icon in the Dock.

Some tools ask for permissions the first time, for example Paper to me for access to the local network, to find your
scanner.

If you have already installed a tool separately, the newer version opens.

## Update

There is no automatic updater. New versions are published on GitHub Releases.

1. Quit Utility to me and any open tools with ⌘Q.
2. Check and unpack the new version as described above.
3. Drag "Utility to me" into Applications and replace the old app.
4. macOS may ask you to allow the app again as described under "If macOS does not open the app", because every community build has
   a new signature. For the same reason, tools may ask for folders or permissions again.

## Uninstall

1. Quit Utility to me and any tools that are open.
2. Move "Utility to me" from Applications to the Trash. This also removes the included tools.

Settings and data of the tools are kept, because separately installed tools use the same ones. The guide of each tool
explains how to delete them.

## Build it yourself

Instead of downloading the community build, you can build the app from source. See
[Building from source](README.md#building-from-source) in the README.

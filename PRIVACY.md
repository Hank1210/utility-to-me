# Privacy

Utility to me shows a list of tools and opens the one you choose. It has no account, no analytics and no telemetry. It
runs in the macOS sandbox without permission to use the network or to open your files.

To decide which copy of a tool to open, it reads the version number of the to-me apps in your Applications folders.

## The included tools

The tools are separate apps with their own permissions:

- **PDF to me, Pic to me and Conv to me** work without an internet connection.
- **Paper to me** connects to the scanner on your local network. If you choose recognition with Claude, it sends the
  scanned pages to Anthropic, using your own API key.
- **MD to me** converts files on your Mac. AI is off by default. If you turn on Claude or an OpenAI-compatible provider, it
  sends text to that provider, using your own API key, and asks you first.

Details are in the repository of each tool.

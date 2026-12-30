<p align="center">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="assets/hero-en-gelap.svg">
    <img src="assets/hero-en-terang.svg" width="100%" alt="SuriotaDesk: a phone taps the office PC, an orange bridge grows to the computer, then a cursor appears there and opens a folder">
  </picture>
</p>

<p align="center">
  <a href="https://github.com/GifariKemal/SuriotaDesk/releases"><img alt="Release" src="https://img.shields.io/github/v/release/GifariKemal/SuriotaDesk?include_prereleases&label=release&color=1C5FA8&labelColor=12355B"></a>
  <a href="LICENSE"><img alt="License AGPL-3.0" src="https://img.shields.io/badge/license-AGPL--3.0-1C5FA8?labelColor=12355B"></a>
  <a href="https://github.com/rustdesk/rustdesk"><img alt="Based on RustDesk 1.5.5" src="https://img.shields.io/badge/based%20on-RustDesk%201.5.5-F2643D?labelColor=12355B"></a>
  <img alt="Rust and Flutter" src="https://img.shields.io/badge/made%20with-Rust%20%2B%20Flutter-1C5FA8?labelColor=12355B">
</p>

<p align="center">
  <a href="README.md">Bahasa Indonesia</a> | <b>English</b> | <a href="STYLING.md">Design guide</a> | <a href="https://gifarikemal.github.io/SuriotaDesk/">Clickable prototype</a>
</p>

SuriotaDesk controls computers and phones remotely through a server you own. The engine is [RustDesk](https://github.com/rustdesk/rustdesk): Rust for the core, Flutter for the interface. This repo adds a brand, its own update path and install scripts. We built it for our team at PT Surya Inovasi Prioritas (SURIOTA) in Batam, Indonesia, and opened it to everyone.

**Why not RustDesk itself?** Most people should simply use [official RustDesk](https://rustdesk.com). SuriotaDesk is useful if you want an example of a fork that keeps following upstream releases, with its own name and update path.

## What is available today

| | Status |
|---|---|
| **Windows and Linux** | automated builds (*Pre-release*), not tested on many devices |
| **Android** | not yet. The official APK comes with the first release |
| **Your own server** | ready, and we run it with the official RustDesk client |
| **Automatic updates** | not switched on, install new versions by hand for now |
| **New interface** | still a design. The app only has the new name, icons, logo and colors |

## Download

<p>
  <a href="https://github.com/GifariKemal/SuriotaDesk/releases"><img src="assets/unduh-windows.svg" width="240" alt="Download for Windows x64, .exe"></a>
  <a href="https://github.com/GifariKemal/SuriotaDesk/releases"><img src="assets/unduh-linux.svg" width="240" alt="Download for Linux x64, .deb"></a>
  <a href="https://github.com/GifariKemal/SuriotaDesk/releases"><img src="assets/unduh-android.svg" width="240" alt="Download for Android universal, .apk"></a>
</p>

The buttons open the releases page. If the file for your device is not there, its build has not finished.

| Device | File | Notes |
|---|---|---|
| Windows 10/11, Intel or AMD | `rustdesk-<version>-x86_64.exe` | runs without installing |
| Windows on ARM | `rustdesk-<version>-aarch64.exe` | |
| Ubuntu and Debian | `rustdesk-<version>-x86_64.deb` or `-aarch64.deb` | |
| Android | `suriotadesk-<version>-universal.apk` | not available yet. Do not install an APK named `rustdesk-`, it carries a test signature |

File names still start with `rustdesk-` because the build system and the updater look for that name.

> [!WARNING]
> The `.exe` has no code signing certificate yet, so Windows SmartScreen will warn you. Compare its SHA-256 with the one on the releases page before opening it: `Get-FileHash .\file-name.exe`

## How it works

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="assets/cara-kerja-en-gelap.svg">
  <img src="assets/cara-kerja-en-terang.svg" width="100%" alt="Devices register an ID with the server, connect directly, or are relayed by the server when the direct path is blocked">
</picture>

The server does two jobs. `hbbs` keeps track of IDs and introduces devices to each other. `hbbr` passes data along when the network blocks a direct path. The session is encrypted between the two devices, so `hbbr` only forwards it.

<details>
<summary><b>The connection, step by step</b></summary>

```mermaid
sequenceDiagram
    participant A as Your device
    participant S as Server (hbbs)
    participant R as Relay (hbbr)
    participant B as Target computer
    A->>S: register ID, send heartbeats
    B->>S: register ID, send heartbeats
    A->>S: I want to reach B's ID
    S->>B: someone wants to connect
    alt Direct path is open
        A->>B: encrypted session, direct
    else Network blocks the direct path
        A->>R: encrypted session
        R->>B: forwarded as is
    end
```

</details>

## Interface design

**This is not in the app yet.** The images show the design we are working toward, with Indonesian text. Click to open the [prototype](https://gifarikemal.github.io/SuriotaDesk/): the connect buttons, search and dark mode all work.

<a href="https://gifarikemal.github.io/SuriotaDesk/">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="assets/layar-windows-gelap.png">
    <img src="assets/layar-windows-terang.png" width="100%" alt="Windows prototype: the device list with one connected computer">
  </picture>
</a>

<p align="center">
  <img src="assets/layar-hp-1.png" width="23%" alt="iPhone prototype: device list">
  <img src="assets/layar-hp-2.png" width="23%" alt="iPhone prototype: controlling a computer">
  <img src="assets/layar-hp-3.png" width="23%" alt="Android prototype: sharing the screen with separate permissions">
  <img src="assets/layar-hp-4.png" width="23%" alt="Android prototype: incoming request from an unknown device">
</p>

<details>
<summary><b>More screens: remote session and file transfer</b></summary>
<br>
<img src="assets/layar-sesi.png" width="100%" alt="Linux prototype controlling a Windows computer">
<br><br>
<img src="assets/layar-file.png" width="100%" alt="File transfer prototype at 67 percent">
</details>

From left to right: device list, controlling a computer, sharing a phone screen, and an incoming request from an unknown device. The rules for color, type and motion are in [STYLING.md](STYLING.md).

## What it can do

All of these come from RustDesk:

- **Remote control:** screen, mouse, keyboard, clipboard and sound
- **Files:** send and fetch in both directions
- **Terminal:** a shell on the target computer without opening its screen
- **TCP tunnel:** bring a remote port to your laptop, such as RDP or a database
- **Unattended access:** a permanent password for servers and unstaffed machines
- **Remote power-on:** Wake-on-LAN, if the target supports it

### Compared with RustDesk

| | Official RustDesk | SuriotaDesk |
|---|---|---|
| Name, icons, colors | RustDesk | SuriotaDesk |
| Update source | `api.rustdesk.com` | this repo's releases page |
| Windows update signing key | held by RustDesk | held by SURIOTA |
| Automatic updates | opt-in | designed to be on by default, not active yet |
| Android application ID | `com.carriez.flutter_hbb` | `com.suriota.desk` |
| Build targets | every platform | Windows, Linux (`.deb`), Android |

Every change is in [`suriota.patch`](suriota.patch) and [`prepare.py`](prepare.py), a few minutes of reading.

## Security

- **Sessions are encrypted** between the two devices. The relay forwards data it cannot read.
- **Set the server key on every client.** The key lets a client verify that it is talking to the right device.
- **The server owner can still see** which IDs and IP addresses connect to each other.
- **Windows files are not code signed yet.** Each file's SHA-256 is on the releases page, and the [build logs](https://github.com/GifariKemal/SuriotaDesk/actions) are public.
- **Who runs this:** PT Surya Inovasi Prioritas (SURIOTA), Batam, Indonesia, [suriota.com](https://suriota.com). The repo lives under its maintainer's GitHub account, and SURIOTA holds the update signing key.

## Use your own server

> [!IMPORTANT]
> Without your own server the app uses RustDesk's public servers. We do not offer a public server.

**You need** a Linux server with a public IP and Docker Compose, plus [uv](https://docs.astral.sh/uv/) and Python 3 on your laptop. Run the commands below from this repo's folder, on the server as well as the laptop:

```bash
git clone https://github.com/GifariKemal/SuriotaDesk
cd SuriotaDesk
```

**1. Open these ports** in the server's firewall:

| Port | Purpose |
|---|---|
| `21115/tcp` | NAT type test |
| `21116/tcp` and `21116/udp` | ID registration and connection setup |
| `21117/tcp` | relay |

Keep `21118` and `21119` closed unless you use the web client. Both trust an IP header that can be forged.

**2. Start the server**, then copy its public key from the log:

```bash
docker compose -f server/compose.yml up -d
docker compose -f server/compose.yml logs hbbs | grep "Key:"
```

**3. Check it from your laptop.** Every line should start with `OK`. The `--public` option also confirms that ports `21118` and `21119` are closed.

```bash
python server/check_server.py server.example.com PUBLIC_KEY --public
```

**4. Create client packages** that carry your server's address and key:

```bash
uv run client/make_config.py server.example.com PUBLIC_KEY
```

For now these packages install the **official RustDesk client**, the path we have tested. Once the first SuriotaDesk release is out, add `GifariKemal/SuriotaDesk` to the end of the command to use our client.

**5. Install on each device** from the `client/dist/` folder:

| Device | How |
|---|---|
| Windows | PowerShell as admin: `powershell -ExecutionPolicy Bypass -File install-windows.ps1` |
| Ubuntu, Debian | `sudo bash install-linux.sh` |
| Android | install the app, open Settings, tap the QR icon, then scan `android-qr.png` |

For machines without an operator, add `-Unattended` on Windows or `--unattended` on Linux. The random password is shown once.

> [!TIP]
> Share `client/dist/` with your team only, because anyone holding the key can use your relay.

<details>
<summary><b>Setting the server in the app, without scripts</b></summary>

Open Settings > Network > ID/Relay server. Put your server's address in **ID server** and the public key from step 2 in **Key**. The other fields can stay empty.

</details>

<details>
<summary><b>The key leaked, or the server needs an update</b></summary>

- **Replace the key:** stop the server, delete `id_ed25519` and `id_ed25519.pub` from the `rustdesk-data` volume and start it again. The server creates a new key, and every client needs it.
- **Update the server:** change the image version in `server/compose.yml`, then run `docker compose -f server/compose.yml up -d`. IDs and the key stay, because they live in the volume.
- **Back up that volume.** If the key is lost, every client has to be set up again.

</details>

## Updates

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="assets/alur-update-en-gelap.svg">
  <img src="assets/alur-update-en-terang.svg" width="100%" alt="RustDesk releases, the patch is applied, GitHub Actions builds, the owner checks it, then devices receive it">
</picture>

**Designed, not switched on yet.** Each new RustDesk release gets our patch and is rebuilt. Devices are offered an update only after the owner has tried it and published it. *Pre-release* files can be downloaded before that check.

| Device | How updates will arrive |
|---|---|
| Windows | automatic, postponed during a session. Metadata is signed with Ed25519 and verified by the app |
| Linux | a daily timer from the installer in `client/`, postponed during a session, SHA-256 verified |
| Android | a notice in the app, installed by hand |

## Done and not done

- [x] Name, icons, logo and colors in the source
- [x] Self-hosted server, tested between Windows and Android with the official RustDesk client
- [x] Interface prototype, light and dark
- [ ] First release tried on Windows, Linux and Android
- [ ] Automatic updates from this repo switched on
- [ ] New layout in the Flutter code
- [ ] Code signing certificate for Windows
- [ ] iPhone

## For developers

The `main` branch holds the patch, icons and scripts, **not the application source**. The full source lives in a **tag** with the same version number as RustDesk, for example [`1.5.5`](https://github.com/GifariKemal/SuriotaDesk/tree/1.5.5).

<details>
<summary><b>Repo contents and build flow</b></summary>

```mermaid
flowchart LR
    U["rustdesk/rustdesk<br>tag 1.5.5"] --> P["prepare.py"]
    X["suriota.patch<br>code"] --> P
    M["merek/<br>icons and logo"] --> P
    P --> T["tag 1.5.5<br>full source"]
    T --> B["GitHub Actions<br>.exe .deb .apk"]
    B --> R["Pre-release"]
    R -->|"owner publishes"| L["Official release"]
```

| Location | Contents |
|---|---|
| [`suriota.patch`](suriota.patch) | code changes against RustDesk |
| [`prepare.py`](prepare.py) | fetches RustDesk, applies the patch and the brand |
| [`config.json`](config.json) | release repo address and update public key |
| [`setup_github.py`](setup_github.py) | sets up keys and a release repo for a new fork |
| [`merek/`](merek) | icons, laid out like the source tree |
| [`publish/`](publish) | signs the update metadata |
| [`server/`](server), [`client/`](client) | self-hosted server and client installers |
| [`docs/`](docs) | prototype site |
| [`assets/`](assets) | images on this page |

</details>

<details>
<summary><b>Building the app</b></summary>

```bash
python prepare.py 1.5.5     # full source in build/
```

Continue with the [RustDesk build guide](https://rustdesk.com/docs/en/dev/build/) inside `build/`.

Prefer not to install build tools? Create your own repo, set `repo` in `config.json`, run `prepare.py`, then push the result as a tag. GitHub Actions in that repo does the build.

</details>

## Questions

<details>
<summary><b>Is it free?</b></summary>

Yes, with no time limit and no paid edition. The only cost is a server, if you run your own.
</details>

<details>
<summary><b>Can it control an Android phone?</b></summary>

Yes. The phone being controlled has to turn on the screen sharing service and the accessibility permission. Android asks for screen recording permission again each time the service starts.
</details>

<details>
<summary><b>Why is there no iPhone version?</b></summary>

iOS does not let an app control an iPhone's screen from outside. Using an iPhone as the controller is possible, but this repo does not build it yet.
</details>

## Help out

Bug reports and suggestions help us most right now, especially from devices we do not have. Open an [issue](https://github.com/GifariKemal/SuriotaDesk/issues/new/choose) or read [CONTRIBUTING.md](CONTRIBUTING.md) first. Please keep vulnerabilities out of issues and follow [SECURITY.md](SECURITY.md).

> [!CAUTION]
> Use it only on devices you own or have permission to access. Taking control of someone else's computer without consent is illegal.

## License and origin

SuriotaDesk is derived from [RustDesk](https://github.com/rustdesk/rustdesk), copyright Purslane Tech Pte. Ltd. and its contributors, with changes by PT Surya Inovasi Prioritas (SURIOTA). Both are licensed under [GNU AGPL-3.0](LICENSE): if you distribute a modified version, provide its source. SuriotaDesk is not an official RustDesk product and is not supported by them.

[Plus Jakarta Sans](https://github.com/tokotype/PlusJakartaSans) by Tokotype, SIL OFL 1.1.

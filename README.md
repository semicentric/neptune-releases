<div align="center">
    <h3>Neptune</h3>
    <p>AI-powered reverse engineering pipeline for firmware SBOM generation and vulnerability correlation</p>
    <br/>
</div>

## Install

```bash
curl -sSL https://raw.githubusercontent.com/neptune-re/neptune-releases/main/install.sh | bash
```

Or download a binary directly from [Releases](https://github.com/neptune-re/neptune-releases/releases).

### Manual Install

| Platform | Architecture | Download |
|---|---|---|
| Linux | x64 | [neptune-linux-x64](https://github.com/neptune-re/neptune-releases/releases/latest/download/neptune-linux-x64) |
| Linux | arm64 | [neptune-linux-arm64](https://github.com/neptune-re/neptune-releases/releases/latest/download/neptune-linux-arm64) |
| macOS | x64 (Intel) | [neptune-macos-x64](https://github.com/neptune-re/neptune-releases/releases/latest/download/neptune-macos-x64) |
| macOS | arm64 (Apple Silicon) | [neptune-macos-arm64](https://github.com/neptune-re/neptune-releases/releases/latest/download/neptune-macos-arm64) |

## Usage

```bash
neptune analyze firmware.bin
neptune analyze firmware.bin --depth deep --arch arm64
neptune scan firmware.bin
neptune diff old.bin new.bin
neptune decompile firmware.bin --function 0x1234
neptune rebuild firmware.bin --refine --max-iterations 5
```

Run `neptune --help` for full usage.

## License

Proprietary. All rights reserved.

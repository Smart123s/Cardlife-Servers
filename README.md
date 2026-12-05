# OpenJam Servers

[![Revolt chat](https://img.shields.io/revolt/invite/jtVE0pD5?label=chat&style=flat-square)](https://rvlt.gg/jtVE0pD5)
[![release version](https://img.shields.io/gitea/v/release/OpenJam/servers?gitea_url=https%3A%2F%2Fgit.ngram.ca%2F&style=flat-square&label=release)](https://git.ngram.ca/OpenJam/cl-servers/releases)
[![indev version](https://img.shields.io/badge/dynamic/toml?url=https%3A%2F%2Fgit.ngram.ca%2FOpenJam%2Fcl-servers%2Fraw%2Fbranch%2Fmain%2FCargo.toml&query=workspace.package.version&label=indev&style=flat-square)](#)


A collection of open source servers for Cardlife

## Usage

To get CardLife to use these servers, replace the `ServerConfig.json` file in the game files with [this ServerConfig.json](assets/cardlife/ServerConfig.json).

### Docker Compose

You can run the auth server using Docker Compose with the prebuilt image from GitHub Container Registry:

```yaml
services:
  cl-auth:
    image: ghcr.io/smart123s/cardlife-servers:latest
    container_name: cl-auth
    restart: unless-stopped
    ports:
      - "8001:8001"
    environment:
      - RUST_LOG=info
```

Then start it with:

```bash
docker compose up -d
```

## Privacy

The minimum amount of data is (and should be) collected to provide the expected functionality.
This means no data is collected or logged except some debug log messages in development versions.
Personal identifiers, such as IP addresses and session tokens, are sent but only exist ephemerally.

## Development

Please refer to the [wiki](/OpenJam/cl-servers/wiki/Dev).

## Contributing

If you can program or are learning Rust, pull requests are appreciated! If you can't and would prefer not to learn, reporting issues is also welcome.

Note: New users cannot create repositories on this git server and so can't create pull requests. If you're interested in contributing code, please ask NGnius to lift that restriction on your account.

If you'd like to discuss, join the [Signal group](https://signal.group/#CjQKIEPim2GPSftMpRv03dhesLxwY9v7TWo2zyBVc8MhaC_zEhDWJ5kEkYBEsj4Fa-0gLcXs) for OpenJam.

# Acknowledgements

Thanks for the moral support from community members who reached out and the few IRL people who I went into unnecessary detail with.


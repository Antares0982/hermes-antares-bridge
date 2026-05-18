# hermes-antares-bridge

RabbitMQ gateway plugin for [Hermes Agent](https://github.com/NousResearch/hermes-agent),
connecting Hermes to the [Antares Telegram Bot](https://github.com/Antares0982/antares-bot)
via public RabbitMQ.

## Overview

This plugin enables Hermes to send and receive Telegram messages through a remote
Telegram bot — no direct Telegram API access required on the Hermes host.
All communication flows through RabbitMQ topic exchanges with TLS client certificate
authentication.

```
Telegram User  <->  Telegram API  <->  antares-bot  <->  RabbitMQ  <->  hermes-antares-bridge  <->  Hermes Agent
```

## Installation

### As a Hermes plugin

```bash
mkdir -p ~/.hermes/plugins/hermes-antares-bridge/
cp -r ./* ~/.hermes/plugins/hermes-antares-bridge/
```

Or via git clone:

```bash
git clone https://github.com/Antares0982/hermes-antares-bridge.git \
  ~/.hermes/plugins/hermes-antares-bridge/
```

### Via Nix

```nix
home.activation.linkHermesPlugin = lib.hm.dag.entryAfter ["writeBoundary"] ''
  mkdir -p ~/.hermes/plugins/hermes-antares-bridge
  ln -sf ${hermes-antares-bridge}/* ~/.hermes/plugins/hermes-antares-bridge/
'';
```

## Configuration

| Env variable | Default | Description |
|---|---|---|
| `ANTARES_RABBITMQ_HOST` | 127.0.0.1 | RabbitMQ server hostname |
| `ANTARES_RABBITMQ_PORT` | 5671 | RabbitMQ port (5671 TLS, 5672 plain) |
| `ANTARES_RABBITMQ_USER` | — | RabbitMQ username |
| `ANTARES_RABBITMQ_PASS` | — | RabbitMQ password |
| `ANTARES_RABBITMQ_VHOST` | / | RabbitMQ virtual host |
| `ANTARES_RABBITMQ_CAFILE` | — | Path to CA certificate for TLS |
| `ANTARES_RABBITMQ_CERTFILE` | — | Path to client certificate for TLS |
| `ANTARES_RABBITMQ_KEYFILE` | — | Path to client key for TLS |
| `ANTARES_ALLOWED_USERS` | — | Comma-separated Telegram user IDs |
| `ANTARES_ALLOW_ALL_USERS` | false | Allow all users (dev only) |

Settings can also be placed in `config.yaml` under `gateway.platforms.antares.extra`.

## Protocol

See `00-protocol.md` in the parent project for the full message protocol specification.

Key exchanges:

| Direction | Exchange | Routing Key |
|---|---|---|
| Bot → Hermes | `alice` (topic) | `alice.hermes` |
| Hermes → Bot | `hermes` (topic) | `hermes.alice` |

## Dependencies

- Python >= 3.11
- `aio_pika` (async RabbitMQ client)
- Hermes Agent >= v0.14.0

## Development

```bash
nix develop    # Enter dev shell with all dependencies
```

## License

MIT

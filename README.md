# Torii

## TODO

- Put Torii running on a Debian servier in proxmox instead of here

## Install it as `systemd` service

Build the release:

```
MIX_ENV=prod mix release
```

Create a systemd service for it:

```
touch /etc/systemd/system/torii_gateway.service

[Unit]
Description=Torii Gateway for IoT stuff
After=network-online.target
Wants=network-online.target

[Service]
TimeoutStartSec=0
Type=notify
Environment="SECRET_KEY_BASE=xxxxxxxxxx"
Environment="TELEGRAM_BOT_TOKEN=cool-token"
Environment="TELEGRAM_GROUP_ID=cool-group"
Environment="PORT=9876"
ExecStart=/home/andre/projs/personal/torii/_build/prod/rel/torii/bin/torii start
ExecStop=/home/andre/projs/personal/torii/_build/prod/rel/torii/bin/torii stop
KillMode=process
Restart=on-failure
RestartSec=5s
SyslogIdentifier=torii-gateway

[Install]
WantedBy=multi-user.target
```

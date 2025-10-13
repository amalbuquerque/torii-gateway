# Torii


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
Environment="SECRET_KEY_BASE='<cool_secret>'"
Environment="PORT=9876"
ExecStart=/home/andre/projs/personal/torii/_build/prod/rel/torii/bin/torii start
Restart=on-failure
RestartSec=5s

[Install]
WantedBy=multi-user.target
```

#!/bin/bash
notify-send "Starting GameDev update"
if [ $(distrobox list | grep GameDev | wc -l) = '1' ]; then
distrobox stop --yes GameDev
distrobox rm -f GameDev
fi
podman pull ghcr.io/insufferablyuseful/boxkit-gamedev:latest
distrobox create --image ghcr.io/insufferablyuseful/boxkit-gamedev:latest --name GameDev --home ~/DistroboxHomes/dotnetenv
notify-send "Finished Gamedev update"

#!/usr/bin/env fish

for id in (pactl list modules short | string match -aei "OBS_Loopback" | awk '{print $1}'); pactl unload-module $id; end

pactl unload-module $(pactl list modules short | grep OBS_Game | awk '{print $1}')

pactl unload-module $(pactl list modules short | grep OBS_Discord | awk '{print $1}')

echo "Unloaded OBS audio setup"

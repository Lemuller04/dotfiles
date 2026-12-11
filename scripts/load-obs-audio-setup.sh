#!/usr/bin/env fish

pactl load-module module-null-sink sink_name=OBS_Game sink_properties=device.description=OBS_Game_Audio
pactl load-module module-loopback source=OBS_Game.monitor sink=alsa_output.usb-3142_fifine_Microphone-00.analog-stereo sink_properties=device.description=OBS_Loopback

pactl load-module module-null-sink sink_name=OBS_Discord sink_properties=device.description=OBS_Discord_Audio
pactl load-module module-loopback source=OBS_Discord.monitor sink=alsa_output.usb-3142_fifine_Microphone-00.analog-stereo sink_properties=device.description=OBS_Loopback_2

echo "Loaded OBS audio setup"

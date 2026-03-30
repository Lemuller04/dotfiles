#!/bin/zsh

# Create a temporary config for cava to output text bars
config_file="/tmp/bar_cava_config"
cat <<EOF > "$config_file"
[general]
bars = 10
[output]
method = raw
raw_target = /dev/stdout
data_format = ascii
ascii_max_range = 7
EOF

# Kill any existing cava processes
pkill -f "cava -p $config_file"

# Read cava output and map it to Nerd Font bar characters
cava -p "$config_file" | while read -r line; do
    echo "$line" | sed 's/0/ /g; s/1/▂/g; s/2/▃/g; s/3/▄/g; s/4/▅/g; s/5/▆/g; s/6/▇/g; s/7/█/g;'
done

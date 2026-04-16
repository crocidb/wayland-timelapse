#!/usr/bin/env bash

FRAMERATE=60
TMPDIR="./_tmp_timelapse"

clean()
{
    printf "Cleaning captures...\n"
    rm -rf "$TMPDIR"
}

generate_video()
{
    printf "Generating video...\n"
    ffmpeg -framerate $FRAMERATE -pattern_type glob -i "$TMPDIR/_timelapse*.png" -c:v libx264 -pix_fmt yuv420p $1
}

printf "Wayland Timelapse\n\n"
if [[ "$1" == "capture" ]]; then
    printf "Capturing timelapse...\n"

    monitor=${2:-}
    cps=${3:-3}
    full=${4:-full}
    output=${5:-out.mp4}

    if [[ -z "$monitor" ]]; then
        printf "Error: monitor parameter is required.\n"
        printf "List available outputs with: wayland-info | grep wl_output or wlr-randr\n"
        exit 1
    fi

    mkdir -p "$TMPDIR"

    waittime=$(LC_NUMERIC=C awk "BEGIN { printf(\"%.4f\", (1 / $cps)) }")

    while true; do
        trap "break" INT
        sleep $waittime

        filename="$TMPDIR/_timelapse_$(echo '('$(date +"%s.%N")' * 1000000)/1' | bc).png"
        grim -o "$monitor" "$filename"
    done

    if [[ "$full" == "full" ]]; then
        generate_video $output

        if [ $? -eq 0 ]; then
            clean
        fi
    fi

    printf "\nDone\n\n"
elif [[ "$1" == "clean" ]]; then
    clean
elif [[ "$1" == "video" ]]; then
    output=${2:-out.mp4}
    generate_video $output

    if [ $? -eq 0 ]; then
        clean
    fi
else
    printf "How to use:\n\t ./wayland-timelapse.sh COMMAND [parameters]\n\n\tThis will start capturing. Press Ctrl+C to stop the capturing and it will generate the final timelapse file.\n\nCommands:\n\t- clean\t\tCleans all the capture files in this directory\n\t- capture\tCaptures the timelapse\n\t\t\t- monitor: Wayland output name (required, e.g. DP-1, HDMI-A-1)\n\t\t\t- cps: Captures per second (default: 3)\n\t\t\t- [full|novideo]: 'full' generates a video after capturing, 'novideo' keeps only the captures (default: full)\n\t\t\t- filename: Name of the output file (default: out.mp4)\n\t- video\t\tMakes the video of all the captures in the current directory\n\nExamples:\n\tList available monitors:\n\t\twlr-randr\n\n\tCapture 1 frame per second from monitor DP-1:\n\t\t./wayland-timelapse.sh capture DP-1 1 full out.mp4\n\n"
fi

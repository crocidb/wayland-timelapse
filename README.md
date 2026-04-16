# Making a timelapse video on Wayland

It seems there's no ready-to-use tool that just makes a screen timelapse on Wayland. So this is a guide to make it happen. 

## Instructions

Install these dependencies in your system:

 - *grim*: to take the screenshots
 - *ffmpeg*: to generate the video

Clone this repository:

```shell
git clone git@github.com:crocidb/wayland-timelapse && cd wayland-timelapse
```

Now run it with the following parameters:

```shell
./timelapse.sh capture [MONITOR] [SHOTS_PER_SECOND] [full|novideo] [OUTPUT_FILE]
```

For example:

```shell
./timelapse.sh capture DP-1 .5 full out.mp4
```

This will capture `.5` screens per second (aka one screen every two seconds) and will remain capturing until you cancel it by pressing **Ctrl+C**, then it will generate the video file.

## How to use

```shell
Wayland Timelapse

How to use:
	 ./wayland-timelapse.sh COMMAND [parameters]

	This will start capturing. Press Ctrl+C to stop the capturing and it will generate the final timelapse file.

Commands:
	- clean		Cleans all the capture files in this directory
	- capture	Captures the timelapse
			- monitor: Wayland output name (required, e.g. DP-1, HDMI-A-1)
			- cps: Captures per second (default: 3)
			- [full|novideo]: 'full' generates a video after capturing, 'novideo' keeps only the captures (default: full)
			- filename: Name of the output file (default: out.mp4)
	- video		Makes the video of all the captures in the current directory

Examples:
	List available monitors:
		wlr-randr

	Capture 1 frame per second from monitor DP-1:
		./wayland-timelapse.sh capture DP-1 1 full out.mp4
```


require("full-border"):setup()

require("ffmpeg-stats"):setup({
     -- Which stats should be shown by default upon opening yazi
     duration = true,
     resolution = true,
     codec = false,
     fps = false,
     bitrate = false,
     audio_codec = false,
     audio_channels = false,
     format = false,
     aspect = false,

     -- Uses theme colour by default
     -- style = ui.Style():fg("cyan"),
})

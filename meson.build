project('ceye', 'cpp',
  version : '1.0.0',
  default_options : [
    'cpp_std=c++23',
    'warning_level=2'
  ]
)

ffmpeg_deps = [
  dependency('libavdevice', static: true),
  dependency('libavformat', static: true),
  dependency('libavcodec', static: true),
  dependency('libavutil', static: true),
  dependency('libswscale', static: true)
]

executable('ceye',
  sources : 'src/main.cpp',
  dependencies : [ ffmpeg_deps],
)

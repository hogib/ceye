project('ceye', 'cpp',
  version : '1.0.0',
  default_options : [
    'cpp_std=c++23',
    'warning_level=2'
  ]
)

opencv_dep = dependency('opencv5')
ffmpeg_deps = [
  dependency('libavdevice'),
  dependency('libavformat'),
  dependency('libavcodec'),
  dependency('libavutil'),
  dependency('libswscale')
]

executable('my_app',
  sources : 'src/main.cpp',
  dependencies : [opencv_dep, ffmpeg_deps],
)

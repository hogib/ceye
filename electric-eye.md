**Video Processing Pipeline**
rov_video_pipeline/

├── include/
│   ├── atomic_params.hpp    # The lock-free std::atomic structs for socket data
│   ├── ring_buffer.hpp      # The smart buffer logic (readers_remaining)
│   ├── capture.hpp          # V4L2/FFmpeg reading thread declarations
│   ├── processor.hpp        # NEON SIMD contrast/mixer math declarations
│   ├── encoder.hpp          # Pi 5 hardware encoder declarations
│   └── socket.hpp           # UDP listener declarations
│
├── src/                     # (Source) The actual C++ implementation
│   ├── main.cpp             # Initializes buffers, spawns the 4 threads, joins them
│   ├── capture.cpp          # Thread 1: Pumping frames into the buffer
│   ├── processor.cpp        # Thread 3: Reading atomics, applying math
│   ├── encoder.cpp          # Threads 2 & 3: Hardware compression routing
│   └── socket.cpp           # Thread 4: The lightweight UDP listener
│
└── build/

## RTSP Test Stream Generator for Computer Vision Model Development

Easily simulate a live RTSP camera feed using FFmpeg and rtsp-simple-server—ideal for testing object detection models, tracking systems or CV pipelines.

This repository provides an easy, repeatable setup to stream any `.mp4` video as an RTSP live feed.

## Features

* Stream any video file as an RTSP live source
* Loops video automatically (simulates continuous camera feed)
* Lightweight — no real camera required
* Ideal for testing:
  * YOLO models
  * DeepStream pipelines
  * OpenCV RTSP ingestion
  * Edge inference workloads

## Requirements
Docker
FFmpeg
opencv-python

## Installations
``` 
pip install -r requirements.txt
```

## Usage

### Start RTSP Server

```bash
./run-rtsp-server.sh
```

This launches a local RTSP server at:

```
rtsp://localhost:8554
```

### Stream a video to the server

Default uses `test.mp4` (place it in the repo directory):

```bash
./stream-with-ffmpeg.sh
```

Stream output will be available at:

```
rtsp://localhost:8554/live.stream
or 
rtsp://localhost:8554/livestream
```

### (Optional) Play the stream

Using **ffplay**:

```bash
ffplay -rtsp_transport tcp rtsp://localhost:8554/live.stream
```

Or in Python (OpenCV example):

```python
python rtsp_stream.py
```

## Notes
* Default streaming uses **TCP** transport for reliability.
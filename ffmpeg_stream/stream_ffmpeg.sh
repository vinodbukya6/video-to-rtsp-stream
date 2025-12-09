# ----------------------------------------------
# Stream a local video file to the RTSP server
# ----------------------------------------------
# Requires:
#   - FFmpeg installed
#   - Video file (default: test.mp4)
#
# Output stream:
#   rtsp://localhost:8554/live.stream
# ----------------------------------------------

# RTSP server url
RTSP_URL="rtsp://localhost:8554/live.stream"
#RTSP_URL="rtsp://localhost:8554/livestream"
VIDEO_FILE = "/sample_video/test.mp4"

# Video file to stream (default: test.mp4)
print("Streaming VIDEO FILE to RTSP_URL...")
ffmpeg -re -stream_loop -1 -i "$VIDEO_FILE" \
  -f rtsp -rtsp_transport tcp "$RTSP_URL"

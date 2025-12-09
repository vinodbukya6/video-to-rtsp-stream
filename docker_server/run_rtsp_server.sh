# ----------------------------------------------
# Run RTSP Simple Server via Docker
# ----------------------------------------------
# Requires:
#   - Docker installed
#   - rtsp-simple-server.yml in project root
#
# Default RTSP URL: rtsp://localhost:8554/live.stream
# ----------------------------------------------
# Config file path
CONFIG_FILE="rtsp-simple-server.yml"

print("Starting RTSP Simple Server with configuration from $CONFIG_FILE")
docker run --rm -it \
  -v "$PWD/$CONFIG_FILE:/rtsp-simple-server.yml" \
  -p 8554:8554 \
  aler9/rtsp-simple-server

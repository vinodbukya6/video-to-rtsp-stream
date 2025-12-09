# rtsp streaming client using OpenCV
import cv2
rtsp_url = "rtsp://localhost:8554/live.stream"
# rtsp_url = "rtsp://localhost:8554/livestream"
cap = cv2.VideoCapture(rtsp_url)
while True:
    ret, frame = cap.read()
    if not ret: break
    cv2.imshow("RTSP Stream", frame)
    if cv2.waitKey(1) == 27: 
        break  # ESC to exit

cap.release()
cv2.destroyAllWindows()
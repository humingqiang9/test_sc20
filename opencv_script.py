import cv2
import numpy as np
import random
import string

# Create a blank image (white background)
image = 255 * np.ones((300, 300, 3), dtype=np.uint8)

# Draw some shapes to make the image more interesting
cv2.rectangle(image, (50, 50), (250, 250), (0, 255, 0), 2)  # Green rectangle
cv2.circle(image, (150, 150), 50, (255, 0, 0), -1)  # Blue circle
cv2.putText(image, 'OpenCV', (90, 160), cv2.FONT_HERSHEY_SIMPLEX, 1, (0, 0, 0), 2)  # Black text

# Skip displaying in headless environment
print("Image created in memory.")

# Generate a random filename
random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10)) + '.jpg'

# Save the image with the random name
cv2.imwrite(random_name, image)
print(f"Image saved as: {random_name}")
from PIL import Image
import numpy as np

# Create a simple test image
width, height = 400, 300
image_array = np.zeros((height, width, 3), dtype=np.uint8)

# Create a simple pattern - red rectangle on top, green in middle, blue on bottom
image_array[0:100, :, 0] = 255  # Red top section
image_array[100:200, :, 1] = 255  # Green middle section
image_array[200:300, :, 2] = 255  # Blue bottom section

# Create PIL Image and save
image = Image.fromarray(image_array)
image.save("test_image.jpg")

print("Test image created: test_image.jpg")
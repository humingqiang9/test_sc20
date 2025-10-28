import cv2
import numpy as np
import random
import string
import os

def generate_random_filename(extension=".py"):
    """Generate a random filename with the given extension."""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}{extension}"

def load_display_save_image(image_path="sample_image.jpg"):
    """
    Load an image (or create a sample), and save this script with a random name.
    Note: In headless environments, we skip the display part.
    """
    try:
        # Load an image (we'll create a sample image if the file doesn't exist)
        if os.path.exists(image_path):
            img = cv2.imread(image_path)
            print(f"Loaded image from {image_path}")
        else:
            print(f"Image file {image_path} not found. Creating a sample image...")
            # Create a sample image
            img = np.zeros((300, 300, 3), dtype=np.uint8)
            # Add some color to the sample image
            img[:] = [255, 100, 0]  # Blue, Green, Red (BGR format)
            # Add a rectangle
            cv2.rectangle(img, (50, 50), (250, 250), (0, 255, 0), 3)
            # Add text
            cv2.putText(img, 'Sample Image', (70, 150), cv2.FONT_HERSHEY_SIMPLEX, 1, (0, 0, 255), 2)
    
        if img is None:
            print("Error: Could not load image.")
            return
        
        # In a headless environment, we skip displaying the image
        print("Processing image (skipping display in headless environment)...")
        
        # Generate a random filename for this script
        random_filename = generate_random_filename(".py")
        
        # Read the current script content
        with open(__file__, 'r') as f:
            script_content = f.read()
        
        # Save the script with the random filename
        with open(random_filename, 'w') as f:
            f.write(script_content)
        
        print(f"Script saved as: {random_filename}")
        
    except Exception as e:
        print(f"An error occurred: {e}")

if __name__ == "__main__":
    load_display_save_image()
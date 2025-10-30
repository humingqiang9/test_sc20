import cv2
import numpy as np
import os
import sys
from datetime import datetime
import random
import string

def generate_random_filename(extension=".py"):
    """Generate a random filename with the given extension"""
    random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    timestamp = datetime.now().strftime("%Y%m%d_%H%M%S")
    return f"{random_string}_{timestamp}{extension}"

def load_and_display_image(image_path):
    """Load and display an image using OpenCV"""
    # Load the image
    img = cv2.imread(image_path)
    
    if img is None:
        print(f"Error: Could not load image from {image_path}")
        return False
    
    # Display the image
    cv2.imshow('Image', img)
    
    # Wait for a key press and then close the window
    print("Press any key to close the image window...")
    cv2.waitKey(0)
    cv2.destroyAllWindows()
    
    return True

def save_script_copy():
    """Save this script with a randomly generated filename"""
    # Get the current script content
    script_content = '''import cv2
import numpy as np
import os
import sys
from datetime import datetime
import random
import string

def generate_random_filename(extension=".py"):
    """Generate a random filename with the given extension"""
    random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    timestamp = datetime.now().strftime("%Y%m%d_%H%M%S")
    return f"{random_string}_{timestamp}{extension}"

def load_and_display_image(image_path):
    """Load and display an image using OpenCV"""
    # Load the image
    img = cv2.imread(image_path)
    
    if img is None:
        print(f"Error: Could not load image from {image_path}")
        return False
    
    # Display the image
    cv2.imshow('Image', img)
    
    # Wait for a key press and then close the window
    print("Press any key to close the image window...")
    cv2.waitKey(0)
    cv2.destroyAllWindows()
    
    return True

def save_script_copy():
    """Save this script with a randomly generated filename"""
    # Get the current script content
    script_content = # This will be replaced with the actual content
    
    # Generate a random filename
    random_filename = generate_random_filename(".py")
    
    # Write the content to the new file
    try:
        with open(random_filename, 'w') as f:
            f.write(script_content)
        print(f"Script saved as: {random_filename}")
        return random_filename
    except Exception as e:
        print(f"Error saving script: {e}")
        return None

def main():
    # Example usage - replace with your image path
    image_path = "example.jpg"  # Change this to your image path
    
    if os.path.exists(image_path):
        success = load_and_display_image(image_path)
        if success:
            print("Image displayed successfully!")
    else:
        print(f"Image file does not exist: {image_path}")
        print("Please provide a valid image path.")
    
    # Save this script with a random name
    saved_filename = save_script_copy()
    if saved_filename:
        print(f"Current script has been saved with random name: {saved_filename}")

if __name__ == "__main__":
    main()
'''
    
    # Generate a random filename
    random_filename = generate_random_filename(".py")
    
    # Write the content to the new file
    try:
        with open(random_filename, 'w') as f:
            f.write(script_content)
        print(f"Script saved as: {random_filename}")
        return random_filename
    except Exception as e:
        print(f"Error saving script: {e}")
        return None

def main():
    # Example usage - replace with your image path
    image_path = "example.jpg"  # Change this to your image path
    
    if os.path.exists(image_path):
        success = load_and_display_image(image_path)
        if success:
            print("Image displayed successfully!")
    else:
        print(f"Image file does not exist: {image_path}")
        print("Please provide a valid image path.")
    
    # Save this script with a random name
    saved_filename = save_script_copy()
    if saved_filename:
        print(f"Current script has been saved with random name: {saved_filename}")

if __name__ == "__main__":
    main()
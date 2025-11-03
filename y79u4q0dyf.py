from selenium import webdriver
from selenium.webdriver.chrome.options import Options
from webdriver_manager.chrome import ChromeDriverManager
from selenium.webdriver.chrome.service import Service
from webdriver_manager.drivers.chrome import ChromeType
import time

# Set up Chrome options
chrome_options = Options()
chrome_options.add_argument("--headless")  # Remove this if you want to see the browser
chrome_options.add_argument("--no-sandbox")
chrome_options.add_argument("--disable-dev-shm-usage")

# Initialize the Chromium driver
service = Service(ChromeDriverManager(chrome_type=ChromeType.CHROMIUM).install())
chrome_options.binary_location = "/usr/bin/chromium"  # Specify the Chromium binary
driver = webdriver.Chrome(service=service, options=chrome_options)

try:
    # Open Google
    driver.get("https://www.google.com")
    
    # Wait a bit to ensure the page loads
    time.sleep(2)
    
    # Verify we're on the Google page
    assert "Google" in driver.title
    
    print("Successfully opened Google!")
    print(f"Page title: {driver.title}")
    
finally:
    # Close the browser
    driver.quit()

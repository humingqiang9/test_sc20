import time
from selenium import webdriver
from selenium.webdriver.chrome.options import Options
from selenium.webdriver.chrome.service import Service
from webdriver_manager.chrome import ChromeDriverManager

def test_open_google():
    # Set up Chrome options (headless for server environments)
    chrome_options = Options()
    chrome_options.add_argument('--headless')  # Run in headless mode since there's no display
    chrome_options.add_argument('--no-sandbox')
    chrome_options.add_argument('--disable-dev-shm-usage')
    
    # Initialize the driver
    service = Service(ChromeDriverManager().install())
    driver = webdriver.Chrome(service=service, options=chrome_options)
    
    try:
        # Open Google
        driver.get('https://www.google.com')
        
        # Wait a bit to see the page load
        time.sleep(2)
        
        # Print the title of the page to verify it loaded
        print(f'Page title: {driver.title}')
        
        # Verify that 'Google' is in the title
        assert 'Google' in driver.title
        
        print('Test passed: Google page loaded successfully!')
        
    finally:
        # Close the browser
        driver.quit()

if __name__ == '__main__':
    test_open_google()

#!/usr/bin/env python3
"""
Web Scraper - Page Title Extractor
This script scrapes page titles from URLs using BeautifulSoup.
"""

import requests
from bs4 import BeautifulSoup
import sys


def scrape_page_title(url):
    """
    Scrape the title from a given URL
    
    Args:
        url (str): The URL to scrape
        
    Returns:
        str: The page title or an error message
    """
    try:
        # Send GET request to the URL
        headers = {
            'User-Agent': 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/91.0.4472.124 Safari/537.36'
        }
        response = requests.get(url, headers=headers)
        response.raise_for_status()  # Raise an exception for bad status codes
        
        # Parse the HTML content
        soup = BeautifulSoup(response.content, 'html.parser')
        
        # Find the title tag
        title_tag = soup.find('title')
        
        if title_tag:
            return title_tag.get_text().strip()
        else:
            return "No title found"
            
    except requests.exceptions.RequestException as e:
        return f"Error fetching URL: {str(e)}"
    except Exception as e:
        return f"Error parsing page: {str(e)}"


def main():
    # Example URLs to demonstrate the functionality
    urls = [
        "https://httpbin.org/html",  # Test page with HTML
        "https://example.com",       # Common example site
        "https://httpbin.org/json"   # JSON endpoint (no title)
    ]
    
    print("Scraping page titles...")
    print("-" * 50)
    
    for url in urls:
        title = scrape_page_title(url)
        print(f"URL: {url}")
        print(f"Title: {title}")
        print("-" * 50)


if __name__ == "__main__":
    main()
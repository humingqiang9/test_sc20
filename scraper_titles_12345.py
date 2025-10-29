#!/usr/bin/env python3
"""
Web Scraper for Page Titles
This script scrapes page titles from a given URL using BeautifulSoup.
"""

import requests
from bs4 import BeautifulSoup
import random
import string

def scrape_page_titles(urls):
    """
    Scrape page titles from a list of URLs
    
    Args:
        urls (list): List of URLs to scrape titles from
    
    Returns:
        list: List of tuples containing (url, title)
    """
    results = []
    
    for url in urls:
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
            title = title_tag.get_text().strip() if title_tag else "No title found"
            
            results.append((url, title))
            
        except requests.exceptions.RequestException as e:
            print(f"Error fetching {url}: {e}")
            results.append((url, "Error occurred while fetching page"))
        except Exception as e:
            print(f"Error parsing {url}: {e}")
            results.append((url, "Error occurred while parsing page"))
    
    return results

def main():
    # Example URLs to scrape
    urls = [
        "https://httpbin.org/html",  # A simple HTML page for testing
        "https://example.com",
        "https://httpbin.org/robots.txt"  # This will likely not have a title
    ]
    
    print("Scraping page titles...")
    results = scrape_page_titles(urls)
    
    print("\nResults:")
    print("-" * 60)
    for url, title in results:
        print(f"URL: {url}")
        print(f"Title: {title}")
        print("-" * 60)

if __name__ == "__main__":
    main()
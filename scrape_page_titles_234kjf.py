#!/usr/bin/env python3
"""
A Python script to scrape page titles from URLs using BeautifulSoup.
This script takes a list of URLs and extracts their titles, saving the results to a file.
"""

import requests
from bs4 import BeautifulSoup
import time
import random
from urllib.parse import urlparse


def scrape_page_title(url):
    """
    Scrape the title from a given URL.
    
    Args:
        url (str): The URL to scrape
        
    Returns:
        str: The title of the page or an error message
    """
    try:
        # Add headers to make the request look more like a real browser
        headers = {
            'User-Agent': 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/91.0.4472.124 Safari/537.36'
        }
        
        response = requests.get(url, headers=headers, timeout=10)
        response.raise_for_status()  # Raise an exception for bad status codes
        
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


def scrape_multiple_pages(urls):
    """
    Scrape titles from multiple URLs.
    
    Args:
        urls (list): List of URLs to scrape
        
    Returns:
        list: List of tuples containing (url, title)
    """
    results = []
    
    for i, url in enumerate(urls):
        print(f"Scraping {i+1}/{len(urls)}: {url}")
        title = scrape_page_title(url)
        results.append((url, title))
        
        # Be respectful and add a small delay between requests
        if i < len(urls) - 1:  # Don't sleep after the last request
            time.sleep(random.uniform(0.5, 1.5))
    
    return results


def save_results_to_file(results, filename="scraped_titles.txt"):
    """
    Save the scraped results to a text file.
    
    Args:
        results (list): List of tuples containing (url, title)
        filename (str): Name of the file to save results to
    """
    with open(filename, 'w', encoding='utf-8') as f:
        f.write("Scraped Page Titles\n")
        f.write("=" * 50 + "\n\n")
        
        for url, title in results:
            f.write(f"URL: {url}\n")
            f.write(f"Title: {title}\n")
            f.write("-" * 50 + "\n")
    
    print(f"Results saved to {filename}")


def main():
    # Example list of URLs to scrape
    urls = [
        "https://httpbin.org/html",  # A test page
        "https://example.com",       # Example domain
        "https://httpbin.org/json",  # Another test page
    ]
    
    print("Starting to scrape page titles...")
    results = scrape_multiple_pages(urls)
    
    print("\nScraping completed. Results:")
    print("=" * 50)
    for url, title in results:
        print(f"URL: {url}")
        print(f"Title: {title}")
        print("-" * 50)
    
    # Save results to a file
    save_results_to_file(results, "scraped_titles.txt")


if __name__ == "__main__":
    main()
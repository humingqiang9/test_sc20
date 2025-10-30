#!/usr/bin/env python3
"""
Web Scraper for Page Titles
This script scrapes page titles from URLs using BeautifulSoup
"""

import requests
from bs4 import BeautifulSoup
import random
import string
from urllib.parse import urlparse


def generate_random_filename():
    """Generate a random filename with .py extension"""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"


def scrape_page_title(url):
    """
    Scrape the title from a given URL
    Args:
        url (str): The URL to scrape
    Returns:
        str: The page title or an error message
    """
    try:
        # Add protocol if missing
        if not url.startswith(('http://', 'https://')):
            url = 'https://' + url
        
        headers = {
            'User-Agent': 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/91.0.4472.124 Safari/537.36'
        }
        
        response = requests.get(url, headers=headers, timeout=10)
        response.raise_for_status()
        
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
    Scrape titles from multiple URLs
    Args:
        urls (list): List of URLs to scrape
    Returns:
        dict: Dictionary with URL as key and title as value
    """
    results = {}
    
    for url in urls:
        print(f"Scraping: {url}")
        title = scrape_page_title(url)
        results[url] = title
        print(f"Title: {title}\n")
    
    return results


def save_results_to_file(results, filename=None):
    """
    Save the scraped results to a file
    Args:
        results (dict): Dictionary of scraped results
        filename (str): Optional filename, if not provided, a random name is generated
    """
    if filename is None:
        filename = generate_random_filename()
    
    with open(filename, 'w', encoding='utf-8') as f:
        f.write("# Scraped Page Titles\n")
        f.write("page_titles = {\n")
        
        for url, title in results.items():
            f.write(f"    '{url}': '{title}',\n")
        f.write("}\n")
        
        f.write("\nif __name__ == '__main__':\n")
        f.write("    for url, title in page_titles.items():\n")
        f.write("        print(f'{url}: {title}')\n")
    
    print(f"Results saved to: {filename}")
    return filename


def main():
    # Example URLs to scrape
    urls = [
        "https://www.python.org",
        "https://www.github.com",
        "https://www.stackoverflow.com"
    ]
    
    print("Starting to scrape page titles...")
    results = scrape_multiple_pages(urls)
    
    # Save to a randomly named Python file
    filename = save_results_to_file(results)
    
    print(f"\nScraping complete! Results saved to {filename}")
    
    # Optionally run the generated file
    print("\nRunning the generated file to verify:")
    import subprocess
    subprocess.run(['python', filename])


if __name__ == '__main__':
    main()
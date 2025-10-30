# Scraped Page Titles
page_titles = {
    'https://www.python.org': 'Welcome to Python.org',
    'https://www.github.com': 'GitHub · Change is constant. GitHub keeps you ahead. · GitHub',
    'https://www.stackoverflow.com': 'Error fetching URL: 403 Client Error: Forbidden for url: https://stackoverflow.com/',
}

if __name__ == '__main__':
    for url, title in page_titles.items():
        print(f'{url}: {title}')

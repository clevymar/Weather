# Weather

Small daily scrapers that email weather info. Run locally (Windows, uv) and on PythonAnywhere (scheduled tasks).

- `rain.py` – OpenWeatherMap 3.0 hourly forecast for home; emails a table, flags precipitation. Local runner: `rain.bat`.
- `Snow/snow.py` – Selenium scrape of myswitzerland.com snow reports for a list of stations; emails an HTML summary.
  Each station is retried `MAX_TRIES` (3) times; stations still failing appear in the email as "Could not be scraped".
- `scrapping.py` – shared helpers: `start_driver` (headless Chrome) and `send_email` (from `email_CLM` in CLM_utils / FinDataScrap/utils).

Server (PythonAnywhere, `~/Weather`): synced via `git pull`. Scheduled tasks: `python Weather/rain.py` (03:50), `python Weather/Snow/snow.py` (05:05).

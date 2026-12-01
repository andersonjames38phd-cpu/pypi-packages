# PyPI Scraper: Python Packages, Downloads, Versions and Licenses

[![Apify Actor](https://img.shields.io/badge/Apify-Actor-blue?logo=apify)](https://apify.com/Turboextract/pypi-packages)
[![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)
[![Pricing](https://img.shields.io/badge/pricing-%240.0005%20per%20package-brightgreen)](#pricing)

**Export Python packages from PyPI with latest version, first and latest release dates, version count, 30 day downloads, download rank, license, supported Python versions, dependencies, development status, repository, docs and issue tracker links.** Search the 15,000 most downloaded packages, list the newest or latest updated packages, or look up any name. No API key.

boto3 was downloaded 2.44 billion times in the last 30 days. Django came in at 52 million, rank 462.

**Try it now →** [apify.com/Turboextract/pypi-packages](https://apify.com/Turboextract/pypi-packages)

---

## Why this exists

- PyPI has no search API, and its search page blocks scripts.
- Download counts live on separate sites from versions and licenses.
- Comparing libraries means opening one project page at a time.
- Python teams need package metadata and downloads in one sheet.

---

## Who this is for

- **Python developers** comparing libraries before they pick one
- **Developer tool companies** finding popular packages and their maintainers' projects
- **Security and SBOM teams** checking licenses, release dates and dependencies
- **Open source maintainers** tracking downloads of their own packages
- **Researchers and AI teams** building datasets of the Python ecosystem

---

## What you get

```json
{
  "name": "Django",
  "version": "6.1.3",
  "summary": "A high-level Python web framework that encourages rapid development and clean, pragmatic design.",
  "license": "BSD-3-Clause",
  "requiresPython": ">=3.12",
  "authors": "Django Software Foundation",
  "latestRelease": "2026-11-03",
  "firstRelease": "2010-05-17",
  "versionCount": 441,
  "downloadsLast30Days": 52103766,
  "downloadRank": 462,
  "dependencies": ["asgiref", "sqlparse", "tzdata"],
  "developmentStatus": "Production/Stable",
  "pythonVersions": ["3.12", "3.13", "3.14", "3.15"],
  "repository": "https://github.com/django/django",
  "documentation": "https://docs.djangoproject.com/",
  "url": "https://pypi.org/project/Django/"
}
```

The sample is shortened. Rows also include maintainers, optional dependencies, extras, frameworks, topics, keywords, homepage, issues, changelog and weekly and daily downloads for packages outside the top 15,000.

---

## How it works

```mermaid
flowchart LR
    A[Search, names or list] --> B[Top 15,000 by downloads]
    A --> C[PyPI newest and updates]
    B --> D[PyPI JSON API]
    C --> D
    D --> E[pypistats downloads]
    E --> F[Rows]
```

---

## Quick start

1. Click **Try for free**.
2. Add **Search** words, like `langchain`, or **Package names**, like `requests`.
3. Or leave both empty and pick a **List**: most downloaded, newest or latest releases.
4. Click **Start**, then export to CSV, JSON, Excel or Google Sheets.

### API

```bash
curl -X POST "https://api.apify.com/v2/acts/Turboextract~pypi-packages/run-sync-get-dataset-items?token=YOUR_TOKEN" \
  -H "Content-Type: application/json" \
  -d '{"searchQueries": ["pytest"], "minDownloads": 100000, "maxResults": 100}'
```

### Python

```python
from apify_client import ApifyClient

client = ApifyClient("YOUR_TOKEN")
run = client.actor("Turboextract/pypi-packages").call(run_input={"packageNames": ["fastapi", "flask"]})
for row in client.dataset(run["defaultDatasetId"]).iterate_items():
    print(row["name"], row["version"], row["downloadsLast30Days"])
```

---

## Input fields

| Field | Default | What it does |
|---|---|---|
| `searchQueries` | django | Words in package names, within the top 15,000 |
| `packageNames` | – | Exact names, any package |
| `listType` | top | Most downloaded, newest packages or latest releases |
| `includeDownloadStats` | true | Day, week and month downloads for packages outside the top 15,000 |
| `minDownloads` | 0 | Skip packages with fewer monthly downloads |
| `updatedWithinDays` | 0 | Only packages released in the last N days |
| `maxResults` | 50 | Total cap per run |

---

## Pricing

**$0.0005 per package delivered.** 1,000 packages cost $0.50.

| Option | 1,000 packages |
|---|---|
| **PyPI Scraper** | **$0.50** |
| BigQuery PyPI dataset | pay per query, SQL needed |
| Copying from pypi.org by hand | days |

---

## Common use cases

- **Library comparison**: downloads, release cadence and Python support side by side
- **License review**: licenses and repositories for every dependency you use
- **Market research**: the most downloaded packages for any keyword, like `llm`
- **New package monitoring**: the newest packages on PyPI, every day
- **Datasets**: Python ecosystem metadata for research or AI

---

## Tips for best results

- **Search** matches package names in the top 15,000. For a niche package, use **Package names**.
- Packages outside the top 15,000 take about a second each because of the pypistats rate limit. Turn off **Download stats** for speed.
- Set **List** to `Newest packages` with a daily schedule to watch new projects appear.

---

## Pairs well with

- [npm Packages Scraper](https://apify.com/Turboextract/npm-packages): JavaScript packages with downloads
- [Anaconda Scraper](https://apify.com/Turboextract/anaconda-packages): conda-forge packages with downloads
- [Hugging Face Models](https://apify.com/Turboextract/huggingface-models): AI models with downloads and likes

---

## FAQ

**Do I need a key?** No. The actor uses the public PyPI JSON API, the public top packages list and pypistats.org.

**Where do download counts come from?** The top 15,000 list is built daily from PyPI's public download logs. Other packages use pypistats.org.

**Does it include author emails?** No. The actor keeps names and drops every email address.

**Can it search all of PyPI?** PyPI has no search API, so search covers the 15,000 most downloaded packages. Exact names work for any package.

**How fresh is the data?** Versions and dates are live. Download counts are at most one day old.

---

## SEO keywords

PyPI scraper, PyPI API export, Python package downloads, top PyPI packages list, Python library statistics, PyPI package metadata, pip package search, Python dependency dataset

---

## Support

- Actor page: https://apify.com/Turboextract/pypi-packages
- Issues and questions: open an issue in this repo
- Community Discord: https://discord.gg/8SrXSCpvgj

Built and maintained by [Turboextract](https://apify.com/Turboextract) on the Apify platform.

---

## License

The documentation and examples in this repository are MIT licensed. The actor itself runs on the Apify platform.

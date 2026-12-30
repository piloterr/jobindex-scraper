<p align="center">
  <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=jobindex-scraper"><img src="images/banner.png" alt="Jobindex Scraper API by Piloterr – scrape Jobindex data as JSON" width="100%"></a>
</p>

# Jobindex Scraper API

[![Discord](https://img.shields.io/badge/Discord-Join%20the%20community-5865F2?logo=discord&logoColor=white)](https://discord.gg/CFj3ph8aHU) [![Get API key](https://img.shields.io/badge/Piloterr-Get%20a%20free%20API%20key-111827)](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=jobindex-scraper) [![API docs](https://img.shields.io/badge/Docs-OpenAPI-0EA5E9)](https://app.piloterr.com/openapi) [![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)

The **Piloterr Jobindex Scraper API** lets you extract public data from Jobindex as **clean, structured JSON** — no proxies, headless browsers or HTML parsing to maintain. Endpoints available in production:

- **Jobindex Job API** — Read one job ad from the Danish job board Jobindex by URL or id: title, company, location, text and apply link.
- **Jobindex Search API** — Search Jobindex jobs in Denmark by keyword or search URL.

Use it for listing monitoring, price benchmarks, stock sourcing or market analytics on second-hand and vehicle marketplaces.

| Endpoint | Path | Credits | What you get |
|---|---|---|---|
| [Jobindex Job API](#jobindex-job-api) | `/v2/jobindex/job` | 100 | Read one job ad from the Danish job board Jobindex by URL or id |
| [Jobindex Search API](#jobindex-search-api) | `/v2/jobindex/search` | 100 | Search Jobindex jobs in Denmark by keyword or search URL. Returns listing cards and pagination. |

## Table of contents

- [How it works](#how-it-works)
- [Jobindex Job API](#jobindex-job-api)
- [Jobindex Search API](#jobindex-search-api)
- [Code examples in other languages](#code-examples-in-other-languages)
- [Practical use cases](#practical-use-cases)
- [Why Piloterr?](#why-piloterr)
- [FAQ](#faq)
- [Official SDKs](#official-sdks)
- [Related scrapers](#related-scrapers)
- [Support](#support)

## How it works

1. **Create a free Piloterr account** and copy your API key from the [dashboard](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=jobindex-scraper).
2. **Send a `GET` (or `POST`) request** to `https://api.piloterr.com/v2/...` with the header `x-api-key: YOUR_API_KEY`.
3. **Receive structured JSON** — Piloterr handles rendering, proxies, retries and parsing.

```bash
export PILOTERR_API_KEY="your-api-key"
pip install requests        # Python
# TypeScript: Node.js 18+ (native fetch), run with `npx tsx file.ts`
```

> Every endpoint accepts both `GET` (query string) and `POST` (JSON body with the same fields).

## Jobindex Job API

Read one job ad from the Danish job board Jobindex by URL or id: title, company, location, text and apply link.

`GET | POST https://api.piloterr.com/v2/jobindex/job` · **100 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | ✅ | A jobindex.dk job URL, or the job id alone. |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/jobindex/job",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "query": "h1729271",
    },
    timeout=120,
)
response.raise_for_status()
data = response.json()

print(json.dumps(data, indent=2, ensure_ascii=False)[:2000])
```

### TypeScript example

```typescript
type JobindexJob = {
  id?: string;
  url?: string;
  title?: string;
  salary?: number;
  company?: string;
  deadline?: unknown;
  location?: string;
  apply_url?: string;
  posted_at?: string;
  company_url?: string;
  description?: string;
  company_logo?: string;
  salary_display?: unknown;
};

const params = new URLSearchParams({
  "query": "h1729271",
});

const response = await fetch(`https://api.piloterr.com/v2/jobindex/job?${params}`, {
  headers: { "x-api-key": process.env.PILOTERR_API_KEY! },
});
if (!response.ok) throw new Error(`Piloterr error ${response.status}: ${await response.text()}`);

const data = (await response.json()) as JobindexJob;

console.log(JSON.stringify(data, null, 2).slice(0, 2000));
```

<details>
<summary><b>POST variant</b></summary>

```http
POST https://api.piloterr.com/v2/jobindex/job
x-api-key: YOUR_API_KEY
Content-Type: application/json

{"query": "h1729271"}
```
</details>

### Output example

Example response from the API reference, abridged — real values depend on the page you scrape.

```json
{
  "id": "h1729271",
  "url": "https://www.jobindex.dk/vis-job/h1729271",
  "title": "Natsygeplejerske til Sundheds- og omsorgspladser",
  "salary": null,
  "company": "Slagelse Kommune",
  "deadline": null,
  "location": "Slagelse",
  "apply_url": "https://www.slagelse.dk/da/ledige-job-i-slagelse-kommune/natsygeplejerske-til-sundheds-og-omsorgspladser-171304/",
  "posted_at": "2026-12-28",
  "company_url": "https://www.jobindex.dk/virksomhed/24112/slagelse-kommune#evalueringer",
  "description": "Vil du være med til at udvikle et nyt sundhedstilbud i tæt samarbejde mellem Slagelse Kommune og regionen? Vi søger en sygeplejerske til …",
  "company_logo": "https://www.jobindex.dk/img/logo/slagelsekommune.gif",
  "salary_display": null
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `id` | string | Job id. |
| `url` | string | Job ad URL. |
| `title` | string | Job title. |
| `salary` | number | Salary amount; can be null. |
| `company` | string | Company name. |
| `deadline` | null | Application deadline; can be null. |
| `location` | string | Work location. |
| `apply_url` | string | External application link. |
| `posted_at` | string | Posting date. |
| `company_url` | string | Company page on Jobindex. |
| `description` | string | Text of the ad. |
| `company_logo` | string | Image URL taken from the ad. |
| `salary_display` | null | Salary label; can be null. |

## Jobindex Search API

Search Jobindex jobs in Denmark by keyword or search URL. Returns listing cards and pagination.

`GET | POST https://api.piloterr.com/v2/jobindex/search` · **100 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | ✅ | Keyword or a www.jobindex.dk search URL. |
| `page` | number | — | Page number. Pages 1, 2, and 3 are different windows. |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/jobindex/search",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "query": "udvikler",
    },
    timeout=120,
)
response.raise_for_status()
data = response.json()

print(json.dumps(data, indent=2, ensure_ascii=False)[:2000])
```

### TypeScript example

```typescript
type JobindexSearch = {
  results?: {
    id?: string;
    url?: string;
    title?: string;
    salary?: unknown;
    company?: string;
    deadline?: string;
    location?: string;
    apply_url?: string;
    posted_at?: string;
    company_url?: string;
    description?: string;
    company_logo?: string;
    salary_display?: unknown;
  }[];
  pagination?: {
    next?: string;
    page?: number;
    per_page?: number;
    total_pages?: number;
    total_results?: number;
  };
};

const params = new URLSearchParams({
  "query": "udvikler",
});

const response = await fetch(`https://api.piloterr.com/v2/jobindex/search?${params}`, {
  headers: { "x-api-key": process.env.PILOTERR_API_KEY! },
});
if (!response.ok) throw new Error(`Piloterr error ${response.status}: ${await response.text()}`);

const data = (await response.json()) as JobindexSearch;

console.log(JSON.stringify(data, null, 2).slice(0, 2000));
```

<details>
<summary><b>POST variant</b></summary>

```http
POST https://api.piloterr.com/v2/jobindex/search
x-api-key: YOUR_API_KEY
Content-Type: application/json

{"query": "udvikler"}
```
</details>

### Output example

Example response from the API reference, abridged — real values depend on the page you scrape.

```json
{
  "results": [
    {
      "id": "h1729290",
      "url": "https://www.jobindex.dk/vis-job/h1729290",
      "title": "Fullstack-udvikler",
      "salary": null,
      "company": "Forsia Forsikring A/S",
      "deadline": "2027-01-25",
      "location": "Odense C",
      "apply_url": "https://forsia.teamtailor.com/jobs/8947589-fullstack-udvikler-til-forsia-forsikring-a-s-odense?promotion=2366602-jobindex",
      "posted_at": "2026-12-28",
      "company_url": "https://www.jobindex.dk/virksomhed/26427/forsia-forsikring-a-s#om-virksomhed",
      "description": "Er du fullstack-udvikler med tyngde i React og Next.js? Og har du erfaring med at udvikle og vedligeholde kundeportaler med tilhørende ap…",
      "company_logo": "https://www.jobindex.dk/img/logo/Forsia_Overgangslogo_24.jpg",
      "salary_display": null
    },
    {
      "id": "h1728256",
      "url": "https://www.jobindex.dk/vis-job/h1728256",
      "title": "IT-udvikler",
      "salary": null,
      "company": "Lalandia Billund A/S",
      "deadline": "2027-01-19",
      "location": "Billund eller Ringkøbing",
      "apply_url": "https://lalandia.career.emply.com/ad/it-udvikler/1c289g/da",
      "posted_at": "2026-12-22",
      "company_url": "https://www.jobindex.dk/virksomhed/34571/lalandia-billund-a-s#om-virksomhed",
      "description": "Vil du være med til at udvikle fremtidens digitale løsninger i Lalandia? Dit primære fokus bliver udvikling af digitale løsninger, der un…",
      "company_logo": "https://www.jobindex.dk/img/logo/lalandialogo.png",
      "salary_display": null
    }
  ],
  "pagination": {
    "next": "https://www.jobindex.dk/jobsoegning?q=udvikler&page=2",
    "page": 1,
    "per_page": 20,
    "total_pages": 50,
    "total_results": 9871
  }
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `results[]` | object[] | Listing cards: id, title, url, company, company_url, company_logo, location, description, posted_at, deadline, apply_url, salary, salary_display. |
| `results[].id` | string |  |
| `results[].url` | string |  |
| `results[].title` | string |  |
| `results[].salary` | null |  |
| `results[].company` | string |  |
| `results[].deadline` | string |  |
| `results[].location` | string |  |
| `results[].apply_url` | string |  |
| `results[].posted_at` | string |  |
| `results[].company_url` | string |  |
| `results[].description` | string |  |
| `results[].company_logo` | string |  |
| `results[].salary_display` | null |  |
| `pagination` | object | page, per_page, total_results, total_pages and next (URL of the next page, or null). |
| `pagination.next` | string |  |
| `pagination.page` | integer |  |
| `pagination.per_page` | integer |  |
| `pagination.total_pages` | integer |  |
| `pagination.total_results` | integer |  |

## Code examples in other languages

Ready-to-run examples live in the [`examples/`](examples) folder. Each one reads your key from the `PILOTERR_API_KEY` environment variable.

| Language | Job | Search |
|---|---|---|
| cURL (Bash) | [`job`](examples/curl/job.sh) | [`search`](examples/curl/search.sh) |
| PHP | [`job`](examples/php/job.php) | [`search`](examples/php/search.php) |
| C# | [`job`](examples/csharp/Job.cs) | [`search`](examples/csharp/Search.cs) |
| Go | [`job`](examples/go/job.go) | [`search`](examples/go/search.go) |
| Java | [`job`](examples/java/JobExample.java) | [`search`](examples/java/SearchExample.java) |
| Ruby | [`job`](examples/ruby/job.rb) | [`search`](examples/ruby/search.rb) |
| Node.js | [`job`](examples/nodejs/job.mjs) | [`search`](examples/nodejs/search.mjs) |

## Practical use cases

- **Listing monitoring** — Get alerted when new ads matching your criteria are published.
- **Price benchmarks** — Compute market prices per model, category or location.
- **Sourcing** — Find stock, vehicles, parts or equipment faster than manual browsing.
- **Market analytics** — Measure supply, turnover and pricing trends over time.
- **Data products** — Feed valuation models and dashboards with structured listings.

## Why Piloterr?

- **No infrastructure** — no proxies, headless browsers or CAPTCHA solving to run yourself.
- **Structured JSON** — stable, documented fields instead of brittle HTML selectors.
- **Pay per request** — transparent credit cost per endpoint, failed requests are retried for you.
- **One API key, hundreds of sources** — Jobindex plus many other e-commerce, search and company data endpoints in the [Piloterr library](https://www.piloterr.com/library?utm_source=github&utm_medium=referral&utm_campaign=jobindex-scraper).
- **Any language** — plain HTTPS + JSON, with examples for Python, TypeScript, cURL, PHP, C#, Go, Java, Ruby and Node.js.
- **Run it over a list** — [Piloterr Dataflow](https://github.com/piloterr/dataflow) calls this API for every row of a CSV or a list, once or on a schedule, and returns the results as a file, an alert or a webhook.

## FAQ

### Is it legal to scrape Jobindex?

Collecting publicly available data is generally allowed in many jurisdictions, but rules depend on your country, the data you collect and how you use it. Avoid personal data unless you have a lawful basis, respect the website's terms where they apply, and get legal advice for your specific use case. This is not legal advice.

### Do I need proxies or a headless browser?

No. Piloterr handles rendering, proxy rotation and retries on its side. You only send an HTTPS request with your `x-api-key` header and receive JSON.

### How much does a request cost?

Credits per call: `/v2/jobindex/job` **100**, `/v2/jobindex/search` **100**. See the [Piloterr website](https://www.piloterr.com?utm_source=github&utm_medium=referral&utm_campaign=jobindex-scraper) for plans.

### What data does the Jobindex API return?

Each endpoint returns structured JSON: **Jobindex Job** — `id`, `url`, `title`, `salary`, `company`, `deadline`; **Jobindex Search** — `results[]`, `results[].id`, `results[].url`, `results[].title`, `results[].salary`, `results[].company`.

### How do I paginate Jobindex results?

Use the `page` parameter and keep requesting while the response indicates more results.

### Which languages are supported?

Any language that can make an HTTP request. This README shows Python and TypeScript; the [`examples/`](examples) folder contains cURL, PHP, C#, Go, Java, Ruby and Node.js.

## Official SDKs

Use Piloterr from your own language with a typed client:

| SDK | Package | Install |
| --- | --- | --- |
| Node.js | [`@piloterr/sdk`](https://www.npmjs.com/package/@piloterr/sdk) | `npm install @piloterr/sdk` |
| Python | [`piloterr`](https://pypi.org/project/piloterr/) | `pip install piloterr` |
| Go | [`piloterr-go`](https://pkg.go.dev/github.com/piloterr/piloterr-go) | `go get github.com/piloterr/piloterr-go` |
| .NET | [`Piloterr`](https://www.nuget.org/packages/Piloterr) | `dotnet add package Piloterr` |
| Ruby | [`piloterr`](https://rubygems.org/gems/piloterr) | `gem install piloterr` |
| PHP | [`piloterr/sdk`](https://packagist.org/packages/piloterr/sdk) | `composer require piloterr/sdk` |
| Java | [`piloterr-java`](https://github.com/piloterr/piloterr-java) | build from source, see its README |
| CLI | [`@piloterr/cli`](https://www.npmjs.com/package/@piloterr/cli) | `npm install -g @piloterr/cli` |
| MCP server | [`@piloterr/mcp`](https://www.npmjs.com/package/@piloterr/mcp) | `npx -y @piloterr/mcp` |

## Related scrapers

- [Agriaffaires Scraper API](https://github.com/piloterr/agriaffaires-scraper)
- [AllKeyShop Scraper API](https://github.com/piloterr/allkeyshop-scraper)
- [Amber Scraper API](https://github.com/piloterr/amberstudent-scraper)
- [Aqar Scraper API](https://github.com/piloterr/aqar-scraper)
- [Arabam Scraper API](https://github.com/piloterr/arabam-scraper)
- [Artnet Scraper API](https://github.com/piloterr/artnet-scraper)
- [All Piloterr scrapers on GitHub](https://github.com/piloterr)

## Support

- 💬 Join the [Piloterr Discord](https://discord.gg/CFj3ph8aHU) to ask questions and share what you build.
- 📚 Browse the [API reference (OpenAPI)](https://app.piloterr.com/openapi) and the [Piloterr library](https://www.piloterr.com/library?utm_source=github&utm_medium=referral&utm_campaign=jobindex-scraper).
- 🔑 [Get your API key](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=jobindex-scraper).

---

<p align="center">
  <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=jobindex-scraper">
    <picture>
      <source media="(prefers-color-scheme: dark)" srcset="images/logo-dark.svg">
      <img src="images/logo.svg" alt="Piloterr" height="32">
    </picture>
  </a>
  <br>
  <sub>Built by <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=jobindex-scraper">Piloterr</a> — web scraping APIs for e-commerce, search, real estate and more, one API key.</sub>
</p>

<sub>Jobindex is a trademark of its respective owner. This repository is not affiliated with or endorsed by Jobindex. Examples are released under the MIT license.</sub>

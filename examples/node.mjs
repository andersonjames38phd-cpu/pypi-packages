// PyPI Scraper - Node.js example
// npm install apify-client
// APIFY_TOKEN=your_token node node.mjs
import { ApifyClient } from 'apify-client';

const client = new ApifyClient({ token: process.env.APIFY_TOKEN });

// Exact packages
const run = await client.actor('Turboextract/pypi-packages').call({
    "packageNames": [
        "fastapi",
        "flask",
        "django"
    ]
});

const { items } = await client.dataset(run.defaultDatasetId).listItems();
for (const item of items) {
    console.log(item.name, item.version, item.downloadsLast30Days);
}

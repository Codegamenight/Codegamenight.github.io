# VO-SEC-001 — preview only

This candidate records document category and response category only. It does not record IP, headers, query strings, user identifiers or referral data. Counts are HTTP GET requests, not unique visitors or completed downloads. Bots and range requests may affect counts. Analytics Engine supplies event timestamps and may sample events; use aggregate reporting only. Cloudflare may separately process traffic data under its own service configuration.

1. Run `node --test worker.test.mjs` from this directory.
2. Create `public/` with ONLY the three accepted website release assets from the parent directory (including the updated HTML notice). Review privacy notice and provider retention before enabling collection.
3. Copy the example configuration to `wrangler.jsonc` only in an isolated preview workspace. Use a separate preview Worker and dataset. Do not attach the production domain. Restrict preview access before testing if it would otherwise be public.
4. Verify PDF responses, no unrelated events, and private account-only analytics access. Use an account-authorized Analytics Engine query; do not expose credentials or public query endpoints.
5. Review the existing production Worker configuration and preserve its domain and settings before any production upgrade. No production deployment is authorized by this package. The static-only dashboard upload is not sufficient for this Worker script.

Example aggregate query for the preview dataset (run through an authorized account interface):
```sql
SELECT blob1 AS document, blob2 AS response_category, SUM(_sample_interval * double1) AS requests
FROM vo_document_requests_preview
WHERE timestamp >= NOW() - INTERVAL '1' DAY
GROUP BY document, response_category
```

See https://developers.cloudflare.com/workers/static-assets/binding/ and https://developers.cloudflare.com/analytics/analytics-engine/sql-api/.

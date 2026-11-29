# Production release gate — VO-SEC-001

Preparation only. Do not deploy or merge without owner approval.

Target: existing victorolaye-portfolio Worker. Dataset: vo_document_requests_production. Do not transfer domains or copy preview Access policy. Before deployment inventory current Domains, Access, settings, and rollback version. The example deliberately omits routes and workers_dev until live routing is reconciled; do not assume omission preserves all settings. Explicitly reconcile every existing hostname and workers.dev setting in the final configuration. Do not publish the repository root. Stage only index.html and the two approved PDFs in security/public.

Analytics Engine retention: three months (https://developers.cloudflare.com/analytics/analytics-engine/limits/). Proposed reporting window 30 days, not a deletion control. No external exports or individual attribution. Cloudflare traffic processing is separate. Review applicable DPA, transfers, account log settings, lawful basis where applicable, privacy notice and authorised account membership before activation. Do not correlate events to particular people.

Run node --test worker.test.mjs and a production-config dry run after routing reconciliation. Record current version, verify rollback procedure, obtain explicit owner release approval, then validate root and existing www behaviour, public access, both PDFs, preview isolation and production dataset SQL. No deployment command is authorised by this document.

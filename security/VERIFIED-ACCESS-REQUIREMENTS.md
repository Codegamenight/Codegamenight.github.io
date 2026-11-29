# VO-SEC-002 — Hybrid professional document access

Owner approved: business email by default; personal email by manual exception. Supersedes standalone VO-SEC-001 production activation. No production deployment or merge authorised by this decision.

## Requirements
- Public homepage and professional profile; both CV and portfolio gated.
- Request form: declared name, organisation, email, optional vacancy reference; clear purpose and retention notice before submission.
- Verify mailbox control through expiring, single-use email challenge; do not treat domain or mailbox control as proof of identity, employment or recruitment mandate.
- Automatic document access only for verified domains classified as eligible business domains under a maintained policy. Unknown domains, personal providers (including Gmail) and ambiguous domains require owner review; disposable addresses rejected. No special exception for a named recruiter.
- Owner may approve or reject verified personal-email requests after independent professional verification. Deny by default; approval is limited, expires and is revocable.
- Owner-only register of volunteered details, verification state, decisions and document delivery events. No covert visitor identification, fingerprinting, IP correlation or recipient-specific tracking. Keep aggregate VO-SEC-001 metrics separate.
- Protect both PDFs with server-side authorization on every GET, HEAD and range request; private storage with no public bucket or direct asset fallback. Disable shared caching of protected responses. Verify all alternate hostnames and paths. Public GitHub repository copies and history, old deployments and other mirrors are bypass risks: inventory and remediate with separate owner approval before claiming confidentiality. Previously downloaded copies cannot be recalled.
- Proposed retention: pending requests 7 days, access records 30 days, subject to owner approval and documented necessity; automated expiry/deletion. No production collection until privacy notice, provider terms and retention controls are validated.
- Email service and private storage selection pending; use separate preview resources, no credentials in GitHub; owner-only admin access, rate limiting, CSRF protection and secure sessions. Verification tokens stored hashed, short expiry, replay prevention. Avoid exposing email addresses in URLs or logs.
- Test eligible and ineligible domains, personal-email manual approval and rejection, invalid/expired/replayed verification, unauthenticated direct PDF requests, alternate hosts, revoked sessions, cache isolation, admin authorization, analytics failure, deletion, and public homepage regression.
- Release only after integrated preview acceptance and explicit owner approval. Do not modify FYVE projects.

## Status
VO-SEC-001 preview analytics accepted; standalone production release held. VO-SEC-002 requirements approved; implementation and provider selection pending.

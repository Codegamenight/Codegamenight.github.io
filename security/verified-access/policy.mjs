// Development policy only. Unknown domains are never automatically approved.
const personal = new Set(['gmail.com','googlemail.com','yahoo.com','hotmail.com','outlook.com','live.com','icloud.com','proton.me','protonmail.com','aol.com']);
export function emailDomain(email) {
 if(typeof email !== 'string' || email.length > 254 || !/^[^\s@]+@[a-z0-9.-]+\.[a-z]{2,63}$/i.test(email)) return null;
 const domain=email.slice(email.lastIndexOf('@')+1).toLowerCase();
 if(domain.length>253 || domain.split('.').some(s=>!s || s.length>63 || s.startsWith('-') || s.endsWith('-'))) return null;
 return domain;
}
export function verifiedDecision(email,{verified=false,eligibleDomains=[],disposableDomains=[]}={}) {
 const domain=emailDomain(email);
 if(!domain || !verified || disposableDomains.includes(domain)) return 'denied';
 if(personal.has(domain)) return 'pending_review';
 return eligibleDomains.includes(domain) ? 'approved' : 'pending_review';
}

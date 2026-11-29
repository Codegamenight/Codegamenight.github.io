const documents = new Map([['/Victor_Olaye_CV.pdf','cv'],['/Victor_Olaye_Portfolio.pdf','portfolio']]);
export default {async fetch(request, env) {
  const doc = documents.get(new URL(request.url).pathname);
  const response = await env.ASSETS.fetch(request);
  if (doc && request.method === 'GET') {
    try { env.DOCUMENT_METRICS.writeDataPoint({blobs:[doc, response.status === 200 ? 'full_response' : response.status === 206 ? 'partial_response' : response.status === 304 ? 'not_modified' : 'other_response'], doubles:[1], indexes:[doc]}); } catch { /* Analytics must not interrupt delivery. */ }
  }
  return response;
}};

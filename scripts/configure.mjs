import {writeFileSync} from 'node:fs';

const {SUPABASE_URL:url,SUPABASE_PUBLISHABLE_KEY:publishableKey} = process.env;
if(!/^https:\/\/[a-z0-9]+\.supabase\.co\/?$/.test(url ?? '') || !/^sb_publishable_[A-Za-z0-9_-]+$/.test(publishableKey ?? '')){
  throw new Error('Configure a URL e a chave pública do projeto Supabase da Susonity.');
}
writeFileSync('dist/supabase-config.json',JSON.stringify({url,publishableKey}));

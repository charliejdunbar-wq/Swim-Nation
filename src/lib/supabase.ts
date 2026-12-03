import { createBrowserClient } from "@supabase/ssr";
export function supabase(){const u=process.env.NEXT_PUBLIC_SUPABASE_URL,k=process.env.NEXT_PUBLIC_SUPABASE_ANON_KEY;if(!u||!k)throw new Error("Configure Supabase environment variables.");return createBrowserClient(u,k);}

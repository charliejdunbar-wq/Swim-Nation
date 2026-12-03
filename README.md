# Swim Nation
A separate Next.js + Supabase starter for public swimming rankings and a restricted administrator importer.

## Setup
1. Create a Supabase project and run `supabase/schema.sql` in its SQL Editor.
2. In Supabase Authentication, create one administrator account. Keep public sign-ups disabled.
3. Replace `ADMIN_USER_UUID` in the SQL policies with that user's Auth UUID, then run the updated policies.
4. Copy `.env.example` to `.env.local` and add your Supabase project URL and anon/public key.
5. Deploy this GitHub repository to Vercel and set the same environment variables.

Public visitors can read rankings. Only the configured administrator UUID can insert, update, or delete records. Never expose a Supabase service-role key in browser code or GitHub. This starter does not store USA Swimming member IDs. Obtain appropriate permission before redistributing data, and minimize personal data about minors.

This repository contains source code, not a deployed website yet.
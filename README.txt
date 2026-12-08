HISAB — SUPABASE DIGITAL KHATA

SETUP
1. Extract this ZIP.
2. In your Supabase project, open SQL Editor, paste setup.sql, and run it once.
3. Open index.html in a browser with internet access. The project URL and publishable key are already configured.
4. Create an account with your email and a password, then sign in. If email confirmation is enabled, confirm the email first.
5. Add customers and record credits/payments. Data is stored in Supabase and scoped to the signed-in account by the RLS policies in setup.sql.

FEATURES
Customer master/opening balances; credit and payment entries; running balances; optional due dates and overdue list; WhatsApp/SMS reminder drafts; customer statements and print/Save as PDF; CSV export; responsive layout; INR.

SECURITY
The sb_publishable key is intended for browser use and is not a secret. Never place a Supabase secret or service_role key in this ZIP. Row Level Security must be enabled and setup.sql policies must be applied before entering real records. Keep account credentials private. Supabase Auth email settings may require confirmation.

LIMITATIONS
This starter stores records in Supabase for signed-in users but has no shop/team membership model, payment-to-invoice allocation, audit trail, scheduled messaging, or automated backups. Reminder links only prepare drafts for manual review and sending. Configure Supabase backups and production auth settings before relying on it for business records.

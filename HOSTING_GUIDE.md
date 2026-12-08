# Free hosting setup

This app is ready to be connected to Supabase and deployed to Vercel.

## 1. Create the free Supabase project

1. Create an account at https://supabase.com.
2. Create a new project and keep the generated database password safe.
3. In **SQL Editor**, run `supabase/schema.sql` from this project. It creates private cloud storage for expenses, habits, and To Do.
4. In **Authentication > Providers**, enable Email.
5. In **Connect**, copy the Project URL and the public publishable (or anon) key.

### Optional: Google sign-in

1. In Supabase, open **Authentication > Providers > Google** and enable it.
2. Create a Google OAuth web client in Google Cloud Console. Add the **Callback URL** shown by Supabase to Google’s authorized redirect URIs.
3. Copy the Google client ID and client secret back into the Google provider fields in Supabase and save.
4. In Supabase **Authentication > URL Configuration**, add your Vercel URL (for example `https://personal-helper1.vercel.app`) to Redirect URLs.

### Password recovery by OTP

1. In Supabase **Authentication > Email Templates**, edit the **Magic Link** template.
2. Replace the confirmation link with `{{ .Token }}` so Supabase emails a code users can type into the app.
3. Use the app's **Forgot password? Use OTP** link. The OTP signs the user in securely, then the app saves the new password.

Never share the `service_role` key. It must never be placed in this app.

## 2. Connect this project locally

1. Copy `.env.example` to `.env.local`.
2. Paste the Project URL and public key.
3. Restart the local server.

## 3. Deploy free on Vercel

1. Create a GitHub account, then upload this project to a private GitHub repository.
2. Create a Vercel account at https://vercel.com and import that repository.
3. In Vercel's Environment Variables, add the same two `VITE_SUPABASE_*` values for Production, Preview, and Development.
4. Click Deploy. Vercel gives you a permanent HTTPS URL.
5. Add that HTTPS URL in Supabase under **Authentication > URL Configuration > Redirect URLs**.

## Notes

- The current local browser backup remains as a fallback.
- After you sign in, expenses, habits, and To Do sync to your account. Keep using the same email on every device.
- On a phone, open the deployed HTTPS site and use **Add to Home Screen** / **Install app** in the browser menu.
- Use the same login on phone and laptop to keep data in sync.

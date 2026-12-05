# Admin dashboard setup

The public website and admin dashboard are hosted on GitHub Pages. Supabase provides the database and secure admin sign-in.

## One-time setup

1. Open your Supabase project: https://supabase.com/dashboard/project/qstkbzkjlzpilbwwawodw
2. Go to **SQL Editor** and run the complete contents of `setup.sql`. This adds the missing enquiry fields and permits visitors to submit enquiries without allowing public visitors to read or manage leads.
3. In **Authentication → Users**, create your admin user with your email and a strong password.
4. In **Authentication → Settings**, disable public sign-ups. Only create trusted admin users.
5. Open **Project Settings → API** and copy the Project URL and the publishable/anon key. Never use or publish the service-role key.
6. Confirm `supabase-config.js` contains the correct project URL and publishable/anon key.
7. Wait for GitHub Pages to publish the updated files.

## Open the dashboard

Visit: https://surendratiwari599-beep.github.io/surendra-websites/admin.html

Sign in with the admin email and password created in Supabase. The dashboard supports viewing enquiries, adding leads, changing lead status, deleting records and exporting CSV.

## Important security notes

- The public website form can **insert** enquiries only. Public visitors cannot read, edit or delete lead records.
- Admin operations require Supabase Authentication.
- Keep public sign-ups disabled and create only trusted admin accounts.
- Never put the Supabase service-role key in website files or a public repository.
- If you rotate the publishable key, update `supabase-config.js` and publish again.

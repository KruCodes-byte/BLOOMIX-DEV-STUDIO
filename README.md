# BLOOMIX DEV STUDIO

Multi-page studio website built with plain HTML, CSS and JavaScript. No build step is required.

## Pages

Home, Services, Works, About, Process, Pricing, Team, Insights, Start a Project, Contact, and Studio Admin (`admin.html`).

## Preview locally

Open `index.html` in a browser for the public pages and `admin.html` for the dashboard preview. Forms and the admin preview save to that browser's local storage until Supabase is configured. For a deployed site, serve the folder as static files; do not rely on `file://` for Supabase requests.

## Connect Supabase

1. Create a Supabase project.
2. Run `supabase-schema.sql` in the Supabase SQL Editor.
3. Put the Project URL and the public anon/publishable key in `config.js`. Never put the `service_role` key in a browser file.
4. In Supabase Authentication, create an admin user. Add that user's UUID to `public.studio_admins` using the example statement at the bottom of the SQL file. Disable public signups for this project.
5. Deploy the static files over HTTPS. The project brief and contact forms then write inquiries to Supabase; sign in at `admin.html` to review and update inquiries and manage project/insight records.

The estimate tool provides a planning range only. Current projects and insights are starter content; the admin library stores records in Supabase, and can be extended to publish those records to the public portfolio.

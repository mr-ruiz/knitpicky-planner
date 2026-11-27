# Knitpicky Sweater Planner

A planner for sweaters knit on an Artisan 70D knitting machine. Each project has a Front, Back, Sleeve and Trims, with a drafting grid in centimetres, a stitch grid, and a row-by-row Knitting view.

The whole app is one file, `index.html`. Projects are saved to Supabase, and you sign in with an emailed link.

## Setup (once)

1. In Supabase, open **SQL Editor** and run `supabase-setup.sql`.
2. In Supabase, open **Authentication → URL Configuration**. Set **Site URL** to the address of this site, for example `https://mr-ruiz.github.io/knitpicky-planner/`, and add the same address under **Redirect URLs**.
3. In this repo, open **Settings → Pages**, choose **Deploy from a branch**, then `main` and `/ (root)`.

The Supabase URL and publishable key in `index.html` are meant to be public. The access rules in `supabase-setup.sql` are what keep each person's projects private. Never put a `service_role` or secret key in this repo.

## Backups

On the Projects page, **Export all** downloads every project to a file, and **Import** adds projects from such a file.

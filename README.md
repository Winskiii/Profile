# Winston Juliand Sitranata — Personal Portfolio

Personal profile and portfolio built with Ruby on Rails 8, Hotwire (Turbo + Stimulus), SQLite, Propshaft, Importmap, and Tailwind CSS v4 (custom editorial design tokens, self-hosted fonts, zero external CDN requests).

## Tech Stack

- **Ruby 3.3+ / Rails 8.1** with SQLite, Propshaft, and Importmap (no npm build pipeline)
- **Hotwire**: Turbo Streams for the contact form, Stimulus (`nav`, `clock`, `reveal`)
- **Styling**: `tailwindcss-rails` with custom `@theme` tokens (`#F4EFE6` paper, `#1A1814` ink, `#6B655A` muted, `#D9D2C3` hairline rule, `#C8472B` vermilion accent)
- **Typography**: Self-hosted `.woff2` variable fonts (`Fraunces`, `Instrument Sans`, `JetBrains Mono`) in `app/assets/fonts/`
- **Testing & Security**: Minitest, Brakeman, `bundler-audit`

## Local Setup

```bash
# Install gems, prepare & seed SQLite, build Tailwind CSS
ruby bin/setup --skip-server

# Start Rails + Tailwind watcher
# macOS / Linux / Git Bash:
bin/dev

# Windows PowerShell:
foreman start -f Procfile.dev
# (or run `ruby bin/rails server` directly after Tailwind is built)
```

Visit `http://localhost:3000`.

## Editing Content

All portfolio data lives in three files:

1. **Identity, links, About & Off the Clock copy**: `config/site.yml` (loaded as `Site.*` via `config/initializers/site.rb`).
   - Before deploying to production, update `base_url` in `config/site.yml` and the `Sitemap:` URL in `public/robots.txt` to your real domain.
2. **Experience, Projects, Skills, Education, Organisations**: `db/seeds.rb`.
   - Seeds are idempotent (`find_or_initialize_by`). Edit `db/seeds.rb` and re-run:
     ```bash
     ruby bin/rails db:seed
     ```
3. **Photography captions**: `config/frames.yml` (maps `frame-01.jpg` -> one-line caption). Any frame without a caption displays its figure number (`Fig. 01`) in mono.

## Replacing Placeholders (Zero Code Changes)

Drop your real files over the placeholder filenames below — no views or helpers need editing:

| Path | Purpose | Notes |
|---|---|---|
| `app/assets/images/winston.jpg` | Profile photo (4:5 portrait) | Container uses `aspect-ratio: 4/5` and `object-fit: cover`; any ratio works safely. |
| `app/assets/images/frames/frame-*.jpg` | Off the Clock gallery | Auto-globbed and sorted by filename (`.jpg`, `.jpeg`, `.png`, `.webp`). Add or remove files freely. |
| `app/assets/images/projects/<slug>.jpg` | Optional project screenshots | Rendered on `/projects/<slug>` automatically once present (e.g. `alivia-residence.jpg`). |
| `app/assets/images/og.png` | Open Graph / social share image | Recommended `1200x630`. |
| `app/assets/images/favicon-source.png` | 512x512 logo/monogram source | After replacing, regenerate favicons (see below). |
| `public/resume.pdf` | Downloadable CV (`/resume`) | Already populated from your provided PDF; replace anytime with the same filename. |

If any image file is missing, the site renders a neutral paper-toned `TODO:` box instead of crashing.

### Regenerating Favicons (ImageMagick)

```bash
magick app/assets/images/favicon-source.png -resize 192x192 public/icon.png
magick app/assets/images/favicon-source.png -resize 180x180 public/apple-touch-icon.png
magick app/assets/images/favicon-source.png -define icon:auto-resize=48,32,16 public/favicon.ico
```

## Optional Contact Email Notifications

Contact form submissions are always stored in SQLite (`messages` table) and logged. To also receive email notifications via `MessageMailer`, set SMTP credentials either via Rails encrypted credentials (`smtp.address`, `smtp.port`, `smtp.user_name`, `smtp.password`) or environment variables (`SMTP_ADDRESS`, `SMTP_PORT`, `SMTP_USER_NAME`, `SMTP_PASSWORD`).

## Security

- **Content-Security-Policy (`config/initializers/content_security_policy.rb`)**: Strict self-only policy (`default-src 'self'`, `object-src 'none'`, `frame-ancestors 'none'`, `base-uri 'self'`, `form-action 'self'`, no `'unsafe-inline'`). Per-request random nonces (`SecureRandom.base64(16)`) authorize Importmap, JSON-LD, and Turbo's progress bar.
- **Transport & Cookie Security**: `config.force_ssl = true` and `config.assume_ssl = true` enabled in production (HSTS + `Secure` cookies alongside Rails' default `HttpOnly` and `SameSite=Lax`).
- **Response Headers**: `X-Frame-Options: DENY`, `Referrer-Policy: strict-origin-when-cross-origin`, `Permissions-Policy: camera=(), microphone=(), geolocation=()`, plus Rails' default `X-Content-Type-Options: nosniff`.
- **Contact Form Protection**: CSRF token verification, Rails 8 `params.expect` strong parameters, `rate_limit to: 5, within: 10.minutes, only: :create`, off-screen honeypot field (`website`), and HMAC-SHA256 salted IP hashing (`Message.hash_ip`) — raw visitor IP addresses are never stored.
- **Privacy**: Raw phone number is never rendered in HTML; only the `https://wa.me/...` link is exposed.
- **Static & Dependency Audits**:
  - `ruby bin/brakeman` — 0 warnings
  - `ruby bin/bundler-audit check --update` — 0 known vulnerabilities
  - Production `Dockerfile` and `.ruby-version` target Ruby `3.3.14` to address CVE-2026-132825.

## Tests & Audits

```bash
ruby bin/rails test
ruby bin/brakeman --no-pager
ruby bin/bundler-audit check --update
```

## Deployment

Rails 8 includes a production `Dockerfile` and `config/deploy.yml` (Kamal):

1. Set your real domain in `config/site.yml` (`base_url`), `public/robots.txt`, and `config/deploy.yml`.
2. Set `RAILS_MASTER_KEY` in `.kamal/secrets` (or your hosting provider).
3. Deploy with `kamal setup` / `kamal deploy`, or build and run the Docker image directly:
   ```bash
   docker build -t winston-portfolio .
   docker run -p 80:80 -e RAILS_MASTER_KEY=<key> winston-portfolio
   ```

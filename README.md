# Commerce Core Template

Reusable Rails e-commerce template with:

- Devise auth
- Admin panel
- Products, categories, cart, checkout, orders
- Admin order management
- Product image uploads (Active Storage)
- White-label brand settings
- 3 built-in free themes + custom theme colors

## Quick Start

1. Install dependencies and prepare DB:

```bash
bundle install
bin/rails db:prepare
```

2. Seed demo data:

```bash
bin/rails db:seed
```

3. Run server:

```bash
bin/rails server
```

4. Demo logins:

- Admin: `admin@demo.com / password123`
- Customer: `customer@demo.com / password123`

## White-Label For Each Client

Use one deployment/database per client website.

### Option A: Bootstrap a new client quickly

```bash
bin/rails "client:bootstrap[Client Store Name,admin@client.com,StrongPassword123]"
```

This will:

- Set website branding defaults
- Create/update admin user
- Ensure key categories (`Men's Wear`, `Women's Wear`, `Others`)

### Option B: Update branding from Admin UI

1. Login as admin
2. Open `/admin/setting`
3. Update:
   - Website name
   - Tagline
   - Support email
   - Primary/secondary colors

Changes apply site-wide immediately.

## Theme System (Shopify-like flow)

Admin can select from 3 free built-in themes:

1. `Royal Blue (Free)`
2. `Emerald Green (Free)`
3. `Sunset Orange (Free)`

Or choose `Custom Colors` and set primary/secondary colors manually.

For additional premium themes, use external paid theme packs or custom CSS bundles (same pattern as Shopify paid themes).

## Creating Many Similar Websites

For each client:

1. Create a separate app instance (or deployment) + separate database.
2. Run:

```bash
bundle install
bin/rails db:prepare
bin/rails "client:bootstrap[Client Name,admin@client.com,StrongPassword123]"
```

3. Login as admin and customize:
   - Categories
   - Products
   - Product images
   - Brand settings (`/admin/setting`)

This gives you repeatable, client-specific websites from the same codebase.

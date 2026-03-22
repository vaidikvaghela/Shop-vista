# ShopVista — Django E-Commerce

A full-featured, premium e-commerce website built with Django. Includes user authentication (signup/login), product catalog, shopping cart, checkout, order management, and an admin panel.

---

## Features

- **Authentication** — Signup, Login, Logout, User Profile
- **Product Catalog** — Categories, Search, Filters, Product Detail pages
- **Shopping Cart** — Add/Remove/Update items, session-based for guests
- **Checkout** — Address form, multiple payment options (COD/UPI/Card)
- **Orders** — Order placement, history, and status tracking
- **Reviews** — Star ratings and comments on products
- **Admin Panel** — Full CRUD via Django admin
- **Responsive Design** — Mobile-first, works on all screen sizes

---

## Tech Stack

| Layer      | Technology                     |
|------------|--------------------------------|
| Backend    | Python 3.10+, Django 4.2       |
| Database   | SQLite (dev) / PostgreSQL (prod) |
| Frontend   | Bootstrap 5, HTML5, CSS3, JS   |
| Fonts      | Cormorant Garamond + DM Sans   |
| Auth       | Django built-in auth system    |

---

## Project Structure

```
ecommerce_project/
├── manage.py
├── requirements.txt
├── setup.sh                        # Quick setup script
├── ecommerce_project/
│   ├── settings.py
│   ├── urls.py
│   └── wsgi.py
├── ecommerce/                      # Main shop app
│   ├── models.py                   # Product, Category, Cart, Order, Review
│   ├── views.py                    # All shop views
│   ├── urls.py
│   ├── admin.py
│   ├── context_processors.py       # Cart count + categories globally
│   ├── fixtures/
│   │   └── sample_data.json        # Demo products
│   ├── static/ecommerce/
│   │   ├── css/style.css
│   │   └── js/main.js
│   └── templates/ecommerce/
│       ├── base.html
│       ├── home.html
│       ├── product_list.html
│       ├── product_detail.html
│       ├── cart.html
│       ├── checkout.html
│       ├── order_success.html
│       ├── order_history.html
│       ├── category_products.html
│       └── includes/
│           └── product_card.html
└── accounts/                       # Auth app
    ├── models.py                   # UserProfile
    ├── views.py
    ├── forms.py                    # SignUpForm, LoginForm, ProfileForm
    ├── urls.py
    ├── admin.py
    └── templates/accounts/
        ├── signup.html
        ├── login.html
        └── profile.html
```

---

## Quick Start

### Option A — Automated Setup

```bash
cd ecommerce_project
chmod +x setup.sh
./setup.sh
```

### Option B — Manual Setup

**1. Create and activate a virtual environment**
```bash
python3 -m venv venv

# macOS / Linux
source venv/bin/activate

# Windows
venv\Scripts\activate
```

**2. Install dependencies**
```bash
pip install -r requirements.txt
```

**3. Run migrations**
```bash
python manage.py makemigrations
python manage.py migrate
```

**4. Load sample data (optional)**
```bash
python manage.py loaddata ecommerce/fixtures/sample_data.json
```

**5. Create a superuser (admin account)**
```bash
python manage.py createsuperuser
```

**6. Start the server**
```bash
python manage.py runserver
```

**7. Open in browser**
```
Main Site:  http://127.0.0.1:8000
Admin:      http://127.0.0.1:8000/admin
```

---

## Pages & URLs

| URL                          | Page                        |
|------------------------------|-----------------------------|
| `/`                          | Home (hero, featured, new)  |
| `/products/`                 | All products with filters   |
| `/products/<slug>/`          | Product detail + reviews    |
| `/category/<slug>/`          | Category product listing    |
| `/cart/`                     | Shopping cart               |
| `/checkout/`                 | Checkout form               |
| `/orders/`                   | Order history               |
| `/accounts/signup/`          | User registration           |
| `/accounts/login/`           | User login                  |
| `/accounts/logout/`          | Logout                      |
| `/accounts/profile/`         | User profile editor         |
| `/admin/`                    | Django admin panel          |

---

## Adding Products via Admin

1. Go to `http://127.0.0.1:8000/admin`
2. Log in with your superuser credentials
3. Under **Ecommerce**, click **Categories** → add categories first
4. Then click **Products** → add products
5. Set `available = True` and `featured = True` to show on homepage
6. Upload product images (stored in `/media/products/`)

---

## Customisation Tips

### Change colour scheme
Edit CSS variables in `ecommerce/static/ecommerce/css/style.css`:
```css
:root {
  --accent: #C8956C;        /* Brand orange — change this */
  --charcoal: #1C1C1E;      /* Primary dark colour */
  --ivory: #FAF8F4;         /* Background */
}
```

### Add product images
Upload images via the admin panel. Supported formats: JPG, PNG, WebP.

### Switch to PostgreSQL (production)
Update `settings.py`:
```python
DATABASES = {
    'default': {
        'ENGINE': 'django.db.backends.postgresql',
        'NAME': 'shopvista_db',
        'USER': 'your_user',
        'PASSWORD': 'your_password',
        'HOST': 'localhost',
        'PORT': '5432',
    }
}
```

---

## Opening in VS Code

```bash
# From the project root
code ecommerce_project/
```

Recommended VS Code extensions:
- **Python** (Microsoft)
- **Django** (Baptiste Darthenay)
- **Pylance**
- **Django Template** (bibhasdn)
- **SQLite Viewer**

---

## Environment Variables (Production)

Create a `.env` file for production secrets:
```
SECRET_KEY=your-secret-key-here
DEBUG=False
ALLOWED_HOSTS=yourdomain.com
DATABASE_URL=postgres://...
```

---

## License

MIT — free to use for personal and commercial projects.

#!/bin/bash
# ShopVista — Quick Setup Script

echo "=================================="
echo "   ShopVista Django E-Commerce"
echo "=================================="
echo ""

# Create and activate virtual environment
echo "[1/6] Creating virtual environment..."
python3 -m venv venv
source venv/bin/activate

# Install dependencies
echo "[2/6] Installing dependencies..."
pip install -r requirements.txt

# Run migrations
echo "[3/6] Running database migrations..."
python manage.py makemigrations
python manage.py migrate

# Load sample data
echo "[4/6] Loading sample product data..."
python manage.py loaddata ecommerce/fixtures/sample_data.json

# Collect static files
echo "[5/6] Collecting static files..."
python manage.py collectstatic --noinput 2>/dev/null || true

# Create superuser prompt
echo ""
echo "[6/6] Create an admin superuser:"
python manage.py createsuperuser

echo ""
echo "=================================="
echo "   Setup Complete!"
echo "=================================="
echo ""
echo "   Run: python manage.py runserver"
echo "   Open: http://127.0.0.1:8000"
echo "   Admin: http://127.0.0.1:8000/admin"
echo ""

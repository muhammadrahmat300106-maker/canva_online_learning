#!/bin/bash
# Jalankan di Bash console PythonAnywhere, dari folder yang berisi manage.py:
#   bash deploy.sh
set -e

PY="${PY:-python3.13}"
DIR="$(pwd)"
NAMA="$(echo "$USER" | tr '[:upper:]' '[:lower:]')"
DOMAIN="${DOMAIN:-$NAMA.pythonanywhere.com}"
WSGI="${WSGI:-/var/www/$(echo "$DOMAIN" | tr '.' '_')_wsgi.py}"

[ -f manage.py ] || { echo "GAGAL: manage.py tidak ada. Masuk dulu ke folder proyek."; exit 1; }
[ -f requirements.txt ] || { echo "GAGAL: requirements.txt tidak ada."; exit 1; }
[ -f "$WSGI" ] || { echo "GAGAL: buat dulu web app di tab Web (Manual configuration)."; exit 1; }

MODUL="$(grep DJANGO_SETTINGS_MODULE manage.py | grep -o "[A-Za-z0-9_.]*\.settings" | head -n 1)"
SETTINGS="$(echo "$MODUL" | tr '.' '/').py"
[ -n "$MODUL" ] && [ -f "$SETTINGS" ] || { echo "GAGAL: settings.py proyek tidak ditemukan."; exit 1; }
echo "Proyek: $MODUL | Domain: $DOMAIN"

[ -d "$HOME/env" ] || "$PY" -m venv "$HOME/env"
source "$HOME/env/bin/activate"
pip install -r requirements.txt

if ! grep -q "# --- DEPLOY ---" "$SETTINGS"; then
cat >> "$SETTINGS" <<EOF

# --- DEPLOY ---
import os
DEBUG = False
ALLOWED_HOSTS = ['$DOMAIN']
STATIC_URL = '/static/'
STATIC_ROOT = os.path.join('$DIR', 'staticfiles')
EOF
fi

python manage.py migrate
python manage.py collectstatic --noinput

cat > "$WSGI" <<EOF
import os
import sys

path = '$DIR'
if path not in sys.path:
    sys.path.append(path)

os.environ['DJANGO_SETTINGS_MODULE'] = '$MODUL'

from django.core.wsgi import get_wsgi_application
application = get_wsgi_application()
EOF

echo
echo "SELESAI. Sekarang di tab Web isi:"
echo "  Virtualenv  : $HOME/env"
echo "  Static files: URL /static/  ->  $DIR/staticfiles"
echo "Lalu klik Reload dan buka https://$DOMAIN/"

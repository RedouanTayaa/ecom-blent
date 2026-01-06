#!/bin/bash
set -e

echo "========================================="
echo "🚀 Démarrage de l'application Flask"
echo "========================================="

if [ ! -f "instance/digimarket.db" ]; then
    echo "📦 Première initialisation : copie de la base de données..."

    if [ -f "/app/instance/digimarket.db.template" ]; then
        cp /app/instance/digimarket.db.template instance/digimarket.db
        echo "✅ Base de données initialisée depuis le template"
    else
        echo "⚠️  Attention : Aucune base de données template trouvée"
        echo "📦 Création d'une nouvelle base de données vide..."
        python -c "from app import app, db; app.app_context().push(); db.create_all()"
    fi
else
    echo "✅ Base de données existante trouvée"
fi

echo "========================================="
echo "🌐 Démarrage de Gunicorn..."
echo "========================================="

exec gunicorn \
    --bind 0.0.0.0:5000 \
    --workers 4 \
    --threads 2 \
    --timeout 120 \
    --access-logfile - \
    --error-logfile - \
    "app:app"

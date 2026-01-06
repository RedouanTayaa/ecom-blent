FROM python:3.12-slim

WORKDIR /app

COPY requirements.txt .

RUN pip install --no-cache-dir -r requirements.txt && \
    pip install --no-cache-dir gunicorn

COPY . .

# Créer le répertoire instance et préparer la DB template
RUN mkdir -p instance && \
    if [ -f instance/digimarket.db ]; then \
        mv instance/digimarket.db instance/digimarket.db.template; \
        echo "DB template created"; \
    fi

# Copier et rendre exécutable le script d'entrypoint
COPY docker-entrypoint.sh /usr/local/bin/
RUN chmod +x /usr/local/bin/docker-entrypoint.sh

EXPOSE 5000

ENV FLASK_APP=run.py
ENV PYTHONUNBUFFERED=1

# Utiliser l'entrypoint pour initialiser la DB
ENTRYPOINT ["docker-entrypoint.sh"]

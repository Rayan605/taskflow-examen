FROM python:3.11-slim-bookworm

# Empêche Python de créer des fichiers .pyc
ENV PYTHONDONTWRITEBYTECODE=1
ENV PYTHONUNBUFFERED=1

# Créer un utilisateur non root
RUN useradd -m appuser

# Dossier de travail
WORKDIR /app

# Copier les dépendances
COPY requirements.txt .

# Installer les dépendances
RUN pip install --no-cache-dir -r requirements.txt

# Copier le code
COPY . .

# Donner la propriété des fichiers à l'utilisateur non root
RUN chown -R appuser:appuser /app

# Passer à l'utilisateur non root
USER appuser

# Commande par défaut
CMD ["python", "app.py"]

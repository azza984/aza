# 1. Image de base
FROM node:18-alpine

# 2. Répertoire de travail dans le conteneur
WORKDIR /app

# 3. Copier package.json et package-lock.json
COPY package*.json ./

# 4. Installer les dépendances
RUN npm install

# 5. Copier tout le reste du code
COPY . .

# 6. Exposer le port 3000
EXPOSE 3000

# 7. Démarrer l'application
CMD ["npm", "start"]


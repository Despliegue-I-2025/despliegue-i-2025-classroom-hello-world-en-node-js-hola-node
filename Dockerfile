# Imagen base ligera
FROM node:18-alpine

# Crear directorio de la app
WORKDIR /usr/src/app

# Copiar package.json y package-lock.json (si existe)
COPY package*.json ./

# Instalar dependencias
RUN npm install --only=production

# Crear usuario no-root
RUN addgroup -S nodeapp && adduser -S nodeapp -G nodeapp

# Copiar el resto del código
COPY . .

# Cambiar propietario de la app al usuario creado
RUN chown -R nodeapp:nodeapp /usr/src/app

# Usar el usuario no-root
USER nodeapp

# Exponer el puerto 3000
EXPOSE 3000

# Comando para ejecutar la app
CMD ["npm", "start"]

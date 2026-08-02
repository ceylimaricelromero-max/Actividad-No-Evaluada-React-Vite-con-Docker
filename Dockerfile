# Etapa 1: Construcción de la aplicación con Node.js
FROM node:20-alpine AS build

WORKDIR /app

# Copiamos los archivos de dependencias primero (mejor uso de la cache de Docker)
COPY package*.json ./
RUN npm install

# Copiamos el resto del código fuente
COPY . .

# Generamos el build de producción de Vite
RUN npm run build

# Etapa 2: Servir la aplicación con Nginx
FROM nginx:alpine

# Copiamos los archivos generados por Vite al directorio que sirve Nginx
COPY --from=build /app/dist /usr/share/nginx/html

EXPOSE 80

CMD ["nginx", "-g", "daemon off;"]

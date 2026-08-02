# mi-app-react

Aplicación simple hecha con **React + Vite**, contenedorizada con **Docker**.

## 🚀 Ejecutar en modo desarrollo (sin Docker)

```bash
npm install
npm run dev
```

Abre http://localhost:5173

## 🐳 Ejecutar con Docker

1. Construir la imagen:

```bash
docker build -t mi-app-react .
```

2. Ejecutar el contenedor:

```bash
docker run -p 8080:80 mi-app-react
```

3. Abrir en el navegador:

```
http://localhost:8080
```

## 🛠️ Tecnologías

- React
- Vite
- Docker (multi-stage build con Nginx)

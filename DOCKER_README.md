# Docker Setup para Audit API

Este proyecto incluye una configuración de Docker Compose para desarrollo local con MongoDB.

## Requisitos Previos

- Docker Desktop instalado
- Docker Compose (incluido en Docker Desktop)

## Estructura de Archivos

- `docker-compose.yml` - Configuración de servicios (Rails + MongoDB)
- `Dockerfile.dev` - Dockerfile optimizado para desarrollo
- `.env.example` - Plantilla de variables de entorno

## Inicio Rápido

### 1. Construir y levantar los servicios

```bash
docker-compose up --build
```

Este comando:
- Construye la imagen de Rails
- Descarga la imagen de MongoDB 7.0
- Inicia ambos servicios
- La aplicación estará disponible en `http://localhost:3000`
- MongoDB estará en `localhost:27017`

### 2. Ejecutar en segundo plano

```bash
docker-compose up -d
```

### 3. Ver logs

```bash
# Todos los servicios
docker-compose logs -f

# Solo Rails
docker-compose logs -f web

# Solo MongoDB
docker-compose logs -f mongodb
```

### 4. Detener los servicios

```bash
docker-compose down
```

### 5. Detener y eliminar volúmenes (datos de MongoDB)

```bash
docker-compose down -v
```

## Comandos Útiles

### Acceder a la consola de Rails

```bash
docker-compose exec web rails console
```

### Ejecutar migraciones/seeds

```bash
docker-compose exec web rails db:seed
```

### Ejecutar tests

```bash
docker-compose exec web rails test
```

### Acceder al contenedor de Rails

```bash
docker-compose exec web bash
```

### Acceder a MongoDB

```bash
# Usando mongosh
docker-compose exec mongodb mongosh -u admin -p password123

# O desde la terminal del contenedor
docker-compose exec mongodb bash
```

### Instalar nuevas gemas

```bash
# Método 1: Reconstruir la imagen
docker-compose up --build

# Método 2: Instalar en el contenedor corriendo
docker-compose exec web bundle install
```

### Ver estado de los servicios

```bash
docker-compose ps
```

## Configuración de MongoDB

El archivo `config/mongoid.yml` ahora soporta dos modos:

### Modo 1: Docker Compose (Local)
Las variables de entorno se configuran automáticamente en `docker-compose.yml`:
- `MONGOID_HOST=mongodb`
- `MONGOID_PORT=27017`
- `MONGOID_USERNAME=admin`
- `MONGOID_PASSWORD=password123`
- `MONGOID_DATABASE=audit_api_development`

### Modo 2: MongoDB Atlas (Cloud)
Para usar MongoDB Atlas, crea un archivo `.env`:

```bash
MONGODB_URI=mongodb+srv://user:password@cluster.mongodb.net/audit_api_development?retryWrites=true&w=majority
```

## Volúmenes Persistentes

El proyecto usa volúmenes para persistir datos:

- `mongodb_data` - Datos de MongoDB
- `mongodb_config` - Configuración de MongoDB
- `bundle_cache` - Gemas de Ruby (acelera rebuilds)

## Troubleshooting

### MongoDB no inicia correctamente

```bash
# Ver logs detallados
docker-compose logs mongodb

# Reiniciar solo MongoDB
docker-compose restart mongodb
```

### Puerto 3000 ya está en uso

```bash
# Cambiar el puerto en docker-compose.yml
ports:
  - "3001:3000"  # Usa el puerto 3001 en tu máquina
```

### Cambios en Gemfile no se reflejan

```bash
# Reconstruir la imagen
docker-compose up --build
```

### Limpiar todo y empezar de nuevo

```bash
# Detener servicios
docker-compose down -v

# Eliminar imágenes
docker-compose down --rmi all

# Reconstruir desde cero
docker-compose up --build
```

## Desarrollo Local sin Docker

Si prefieres usar MongoDB Atlas en lugar de Docker:

1. Crea un archivo `.env`:
   ```bash
   MONGODB_URI=mongodb+srv://erikmoreno0813_db_user:rTyinpxMo9rWsEpu@cluster0.bartbjy.mongodb.net/audit_api_development?retryWrites=true&w=majority&appName=Cluster0
   ```

2. Instala las gemas:
   ```bash
   bundle install
   ```

3. Inicia el servidor:
   ```bash
   rails server
   ```

## Credenciales de MongoDB Local

- **Host**: localhost:27017
- **Usuario**: admin
- **Contraseña**: password123
- **Base de datos**: audit_api_development
- **Auth Source**: admin

**NOTA**: Estas credenciales son solo para desarrollo local. Nunca uses estas credenciales en producción.

## Siguiente Paso

Una vez que los servicios estén corriendo, puedes:
1. Visitar `http://localhost:3000`
2. Ejecutar la consola de Rails: `docker-compose exec web rails console`
3. Crear modelos y probar la conexión a MongoDB

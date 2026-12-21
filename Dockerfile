# Utilizamos Nginx en su versión ligera basada en Alpine
FROM nginx:alpine

# Copiamos los archivos de la aplicación al directorio público de Nginx
COPY src/ /usr/share/nginx/html/

# Exponemos el puerto HTTP utilizado por Nginx
EXPOSE 80
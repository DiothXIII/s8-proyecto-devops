# AgendaTurnos

## 1. Descripción del proyecto

AgendaTurnos es una aplicación web desarrollada como parte de un proyecto académico de DevOps. Su propósito es implementar un entorno de integración y entrega continua (CI/CD), utilizando Docker para la contenerización del servicio y GitHub Actions para automatizar la construcción, validación y simulación del despliegue de la aplicación.

La aplicación está compuesta por archivos HTML y CSS, y es servida mediante un servidor web Nginx dentro de un contenedor Docker.

## 2. Objetivos

- Implementar una aplicación web contenerizada.
- Configurar un entorno reproducible mediante Docker Compose.
- Automatizar la construcción y validación de la aplicación mediante GitHub Actions.
- Verificar el funcionamiento de las rutas HTTP.
- Supervisar el estado del contenedor mediante registros y métricas.
- Analizar el comportamiento del servicio y proponer mejoras operacionales.

## 3. Tecnologías utilizadas

| Tecnología | Función |
|---|---|
| HTML5 | Estructura de las páginas web. |
| CSS3 | Presentación y estilos de la aplicación. |
| Docker | Construcción y ejecución del contenedor. |
| Docker Compose | Configuración y administración del servicio. |
| Nginx | Servidor web utilizado para publicar la aplicación. |
| Git | Control de versiones del proyecto. |
| GitHub | Almacenamiento del repositorio. |
| GitHub Actions | Automatización del pipeline CI/CD. |

## 4. Estructura del proyecto

```text
s8-proyecto-devops/
├── .github/
│   └── workflows/
│       └── ci-cd.yml
├── evidencias/
│   ├── despliegues/
│   ├── logs/
│   ├── metricas/
│   └── pipelines/
├── src/
│   ├── index.html
│   ├── styles.css
│   └── verificacion.html
├── .gitignore
├── Dockerfile
├── docker-compose.yml
└── README.md
```

### Descripción de los componentes

- **src/index.html:** página principal de la aplicación.
- **src/styles.css:** hoja de estilos utilizada por la página web.
- **src/verificacion.html:** página destinada a comprobar la disponibilidad del servicio.
- **Dockerfile:** define la imagen base Nginx y copia los archivos de la aplicación al directorio público del servidor.
- **docker-compose.yml:** configura el servicio, el puerto de acceso, la política de reinicio, la comprobación de salud y la rotación de registros.
- **.github/workflows/ci-cd.yml:** contiene la automatización CI/CD mediante GitHub Actions.
- **evidencias/:** almacena las capturas correspondientes a las actividades de implementación, despliegue, monitoreo y análisis.
- **.gitignore:** establece los archivos y directorios que Git debe excluir del seguimiento.

## 5. Requisitos para ejecutar el proyecto

Para ejecutar la aplicación localmente se requiere:

- Docker Desktop instalado y en funcionamiento.
- Docker Compose disponible mediante el comando `docker compose`.
- Git para clonar el repositorio.

## 6. Instalación y ejecución

Clonar el repositorio:

```bash
git clone https://github.com/DiothXIII/s8-proyecto-devops.git
```

Ingresar al directorio:

```bash
cd s8-proyecto-devops
```

Construir e iniciar el servicio:

```bash
docker compose up -d --build
```

Comprobar el estado del contenedor:

```bash
docker compose ps
```

## 7. Acceso a la aplicación

Una vez iniciado el servicio, la aplicación queda disponible localmente en las siguientes direcciones:

- **Página principal:** http://localhost:8080/
- **Página de verificación:** http://localhost:8080/verificacion.html

La página de verificación permite comprobar que el servidor web está entregando correctamente el contenido esperado.

## 8. Automatización CI/CD

El proyecto utiliza GitHub Actions para automatizar tres etapas:

1. **Construcción:** valida la configuración de Docker Compose y construye la imagen Docker.
2. **Pruebas:** inicia la aplicación y comprueba que las rutas principales respondan correctamente.
3. **Despliegue simulado:** se ejecuta después de superar las pruebas y únicamente cuando los cambios llegan a la rama `main`.

El pipeline se activa mediante eventos `push` y `pull_request` dirigidos a la rama `main`.

El despliegue se realiza en el entorno de GitHub Actions como una simulación automatizada; no corresponde a una publicación en un servidor de producción externo.

## 9. Monitoreo y evidencias

El proyecto incluye un conjunto de evidencias organizadas por categoría:

- **despliegues:** estado del servicio y acceso a las páginas desde el entorno local.
- **logs:** registros del contenedor y resultados de las solicitudes HTTP.
- **metricas:** mediciones de consumo de CPU, memoria, red y operaciones de entrada/salida.
- **pipelines:** estructura del proyecto y ejecuciones de GitHub Actions.

Estas evidencias permiten respaldar las actividades de implementación, validación, monitoreo y propuestas de mejora.

## 10. Detención del servicio

Para detener y eliminar los contenedores y recursos asociados al proyecto:

```bash
docker compose down
```

---

**Proyecto académico:** Implementación de un entorno DevOps con Docker, Docker Compose y GitHub Actions.

---

|Estudiante :| Diego Jara Carrasco|
|---|---|

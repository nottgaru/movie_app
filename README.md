# App Movie — Flutter

Aplicación de películas desarrollada con Flutter y Dart. Consulta películas y sus detalles desde [The Movie Database (TMDB)](https://www.themoviedb.org/). Incluye una función de valoración personal de una a cinco estrellas.

## Funcionalidades

- Lista de películas consultadas a TMDB.
- Vista de detalle con imagen, sinopsis, calificación de TMDB y fecha de estreno.
- Valoración personal mediante cinco estrellas.
- Guardado local de la valoración por película. Cada película conserva su propia puntuación en el dispositivo.
- Estado de carga, mensaje de error y opción para volver a intentar cargar las películas.

## Requisitos

- Flutter 3.44.0 o superior, con Dart 3.13.2 o superior.
- Una clave de API de TMDB.

## Configuración y ejecución

1. Instala Flutter y configura un emulador o conecta un dispositivo.
2. Obtén una clave de API de TMDB desde tu cuenta.
3. En la raíz del proyecto, ejecuta:

   ```bash
   flutter pub get
   flutter run --dart-define=TMDB_API_KEY=TU_CLAVE_DE_TMDB
   ```

   Reemplaza `TU_CLAVE_DE_TMDB` por tu clave real. El primer `flutter pub get` también actualizará `pubspec.lock` con la nueva dependencia de almacenamiento local.

Para crear una compilación APK:

```bash
flutter build apk --dart-define=TMDB_API_KEY=TU_CLAVE_DE_TMDB
```

La clave ya no está escrita directamente en el código fuente. Ten en cuenta que una clave incluida en una aplicación cliente compilada no se considera un secreto absoluto; para un sistema de producción, lo adecuado es proteger el acceso a servicios externos mediante un backend.

## Pruebas

Después de descargar las dependencias, ejecuta:

```bash
flutter test
flutter analyze
```

Las pruebas incluidas comprueban que se muestren cinco estrellas y que el usuario pueda seleccionar una valoración.

## GitHub

El ZIP original contenía un repositorio Git cuyo remoto apuntaba a un repositorio de otra persona. Esta copia mejorada se entrega sin la carpeta `.git` para que puedas crear un historial nuevo y conectarla a tu propia cuenta sin enviar cambios al repositorio original.

Después de crear un repositorio vacío en GitHub, ejecuta estos comandos desde la raíz del proyecto:

```bash
git init
git add .
git commit -m "Mi versión de App Movie con valoración por estrellas"
git branch -M main
git remote add origin https://github.com/USUARIO/REPOSITORIO.git
git push -u origin main
```

Reemplaza `USUARIO/REPOSITORIO` por los datos de tu repositorio.

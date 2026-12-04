# MarvelHeroes UD3 · proyecto de partida

Abre esta carpeta en Android Studio y ejecuta `flutter pub get`.
El catálogo y las imágenes locales permiten reconocer la aplicación de UD2.

- A1. Completa `fetchCatalog` y activa su carga al iniciar. Quita el catálogo de
  muestra del arranque. La vista ya filtra por nombre con `contains` y puede
  mostrar imágenes HTTPS. Revisa el permiso INTERNET del manifiesto principal.
- A2. Completa lectura, alta y baja con Drift usando fichas del catálogo remoto.
  La tabla y su código generado ya están preparados. Completa el acelerómetro.
- A3. Completa el envío por Wi-Fi y la política de HTTP local. El receptor ya
  está preparado.

Ejecuta con `flutter run --dart-define-from-file=config/conexion_api_UD3.json`.
El archivo incluye la URL y una clave publicable. Consulta el enunciado y los
libros para las pruebas de cada hito. La app muestra avisos de los retos pendientes.

Los recursos gráficos de inicio mantienen la procedencia declarada en
`PROCEDENCIA.md`.

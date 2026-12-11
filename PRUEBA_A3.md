# A3 · Dos móviles y permisos

## Preparación

- **A (emisor):** emulador de móvil `sdk_gphone64_x86_64` (`emulator-5556`), IP `10.0.2.15`.
- **B (receptor):** emulador Pixel Tablet (`emulator-5554`), IP `10.0.2.16`.
- La misma versión de la app está instalada en los dos con:
  `flutter run -d <emulador> --dart-define-from-file=config/conexion_api_UD3.json`
- El catálogo remoto de A1 se carga al arrancar en A y en B.

Cada emulador de Android Studio tiene su propia red virtual, así que A no
puede llegar directamente a la IP de B. Para simular la misma Wi-Fi se
redirige el puerto 8765 del ordenador hacia B:

```
adb -s emulator-5554 forward tcp:8765 tcp:8765
```

Desde A se usa la IP `10.0.2.2`, que en un emulador es el ordenador, y el
ordenador pasa la petición al puerto 8765 de B. Con dos móviles reales en la
misma Wi-Fi se pondría directamente la IPv4 de B.

## A3 · Wi-Fi

`PeerService.send` hace `POST http://<IP>:8765/hero` con el cuerpo
`{"hero_id":"thor"}` y comprueba en la respuesta:

- que el estado HTTP es 200,
- que `ok` es `true`,
- que `hero_id` es el mismo que se envió.

### B muestra el ID y A confirma el mismo ID

| B recibe | A confirma |
|---|---|
| ![B recibe thor](capturas/01_B_recibe_thor.png) | ![A confirma thor](capturas/02_A_confirma_thor.png) |
| `Recibido: thor` | `Confirmado por 10.0.2.2: thor` |

### Con B cerrado aparece un fallo

B sale de «Intercambio Wi-Fi» y vuelve al catálogo, así que el receptor se
cierra. A vuelve a enviar Thor:

| A sin confirmación | B cerrado (en el catálogo) |
|---|---|
| ![A fallo B cerrado](capturas/03_A_fallo_B_cerrado.png) | ![B cerrado](capturas/04_B_cerrado_en_catalogo.png) |

Mensaje en A: `Sin confirmación: ClientException: Connection closed before full header was received, uri=http://10.0.2.2:8765/hero`

### Fallo con una IP errónea

En A se escribe `10.0.2.99`, una IP donde no hay ningún receptor:

![A fallo IP errónea](capturas/05_A_fallo_ip_erronea.png)

Mensaje en A: `Sin confirmación: ClientException with SocketException: No route to host (OS Error: No route to host, errno = 113), address = 10.0.2.99`

### Thor en los dos catálogos

Después del envío correcto se abre Thor en el catálogo de A y en el de B. Los
dos muestran la ficha remota cargada en A1: imagen HTTPS, equipo
«Vengadores», la descripción y las estadísticas Power 100 e Intelligence 69.

| B | A |
|---|---|
| ![Thor en B](capturas/06_B_ficha_thor.png) | ![Thor en A](capturas/07_A_ficha_thor.png) |

## A3 · Android

Manifiesto principal, `android/app/src/main/AndroidManifest.xml`:

```xml
<uses-permission android:name="android.permission.INTERNET" />
<application android:label="MarvelHeroes UD3"
    android:name="${applicationName}"
    android:icon="@mipmap/ic_launcher"
    android:usesCleartextTraffic="true">
```

### Permiso INTERNET

INTERNET se añadió en A1. Es el permiso que deja a la app abrir conexiones de
red, y sin él no funcionaría ninguna de las comunicaciones probadas:

- el GET HTTPS del catálogo y la descarga de las imágenes (A1),
- el servidor que abre B en el puerto 8765 para recibir el héroe,
- el POST HTTP que envía A a B.

Es un permiso normal: Android lo concede al instalar la app, sin preguntar al
usuario.

### Política de tráfico HTTP local

Android bloquea por defecto el tráfico HTTP sin cifrar (cleartext). Con
`android:usesCleartextTraffic="true"` en `<application>` el envío entre
móviles por `http://` a una IP local no se bloquea.

Por qué es aceptable:

- El receptor es un servidor sencillo dentro de la app, sin certificado, así
  que no puede usar HTTPS.
- Las IP de la Wi-Fi cambian en cada red, así que no se pueden poner en una
  lista fija de direcciones permitidas.
- Solo viaja el ID de un héroe (`thor`), sin datos personales ni claves.
- El receptor solo está activo mientras «Intercambio Wi-Fi» está abierta, y
  solo acepta `POST /hero` con un ID válido.
- La API remota sigue siendo HTTPS: `fetchCatalog` rechaza cualquier URL que
  no empiece por `https`, así que la clave publicable nunca viaja sin cifrar.

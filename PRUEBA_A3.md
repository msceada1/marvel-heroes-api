# A3 · Dos móviles y permisos

## Preparación

- Móvil A (emisor): ____________________
- Móvil B (receptor): ____________________
- Misma red Wi-Fi en los dos: ____________________
- Misma versión instalada en los dos con:
  `flutter run --dart-define-from-file=config/conexion_api_UD3.json`
- El catálogo remoto se carga al arrancar en A y en B.

## Pasos

1. En B abro **Intercambio Wi-Fi** y anoto su IPv4: `___.___.___.___`
2. En A abro **Intercambio Wi-Fi**, escribo la IPv4 de B, elijo **Thor** y pulso **Enviar héroe**.
3. A envía por HTTP local `POST http://<IP de B>:8765/hero` con el cuerpo `{"hero_id":"thor"}`.
4. `PeerService.send` comprueba en la respuesta:
   - que el estado HTTP es 200,
   - que `ok` es `true`,
   - que `hero_id` es el mismo que se envió (`thor`).

## Resultados

| Prueba | Qué se ve en A | Qué se ve en B | Resultado |
|---|---|---|---|
| Envío correcto | `Confirmado por <IP>: thor` | `Recibido: thor` | |
| Receptor cerrado (B sale de la pantalla) | `Sin confirmación: ...` (conexión rechazada o tiempo agotado) | Nada | |
| IP errónea | `Sin confirmación: ...` (tiempo agotado tras 5 s) | Nada | |

Después del envío correcto abro Thor en el catálogo de A y en el de B: los dos
muestran la ficha remota cargada en A1 (nombre, imagen HTTPS, equipo y
estadísticas de `hero_extras`).

| Móvil | Ficha de Thor remota | Resultado |
|---|---|---|
| A | | |
| B | | |

## Permisos y política de tráfico

**INTERNET** (añadido en A1 en el manifiesto principal) es el permiso que deja a
la app abrir cualquier socket de red. Sin él no funcionaría ninguna de las
comunicaciones probadas:

- el GET HTTPS del catálogo y la descarga de las imágenes (A1),
- el servidor que abre B en el puerto 8765 para recibir el héroe,
- el POST HTTP que envía A a la IP de B.

**Política de tráfico HTTP local**: Android bloquea por defecto el tráfico HTTP
sin cifrar (cleartext). En el `<application>` del manifiesto principal se añade
`android:usesCleartextTraffic="true"` para que el envío entre móviles por
`http://` a la IP local no se bloquee.

Por qué es aceptable:

- El receptor es un servidor sencillo dentro de la app, sin certificado, así que
  no puede usar HTTPS.
- Las IP de la Wi-Fi cambian en cada red, por lo que no se pueden poner en una
  lista fija de dominios permitidos.
- Solo viaja el ID de un héroe (`thor`), no hay datos personales ni claves.
- El receptor solo está activo mientras la pantalla de Intercambio Wi-Fi está
  abierta y solo acepta `POST /hero` con un ID válido.
- La API remota sigue siendo HTTPS: `fetchCatalog` rechaza cualquier URL que no
  empiece por `https`, así que la clave publicable nunca viaja en claro.

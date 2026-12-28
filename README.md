# juego-interactivo-para-cumpleanero

**Cinco pistas**: aventura retro en píxeles para un cumpleaños. Se recorre una casa de noche, se resuelven cinco acertijos y se abre un cofre con una sorpresa.

- `index.html`: el juego completo, en un solo archivo. Se abre directamente en el navegador, sin instalar nada (las fuentes vienen de Google Fonts).
- `muerte-a-las-once/index.html`: **Muerte a las once**, juego de deducción en una mansión, con el mismo estilo. Seis sospechosos, seis armas y seis salas; hay pruebas plantadas, trampas, apagón y pasadizos. El caso se genera al azar en cada partida.
- `descartado/torre-de-pastel.html`: primera versión, un juego de apilar pisos de pastel que no se usó.

## Personalizar

En `index.html`, el objeto `GIFT` al principio del script contiene el nombre, el mensaje final, la firma y el aspecto de los dos personajes (índices de `LOOK`). Con `ready: false` aparece un botón para rellenarlo desde la propia página.

## Controles

Tocar o hacer clic para caminar y mirar objetos; o flechas (WASD) y barra espaciadora.

## App de Android

`android/construir.sh` empaqueta «Muerte a las once» en un APK que funciona sin internet y sin pedir permisos. Los requisitos están al principio del script. La llave de firma y el APK no se guardan en el repositorio.

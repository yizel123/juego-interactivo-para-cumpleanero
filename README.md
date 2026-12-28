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

`android/construir.sh` empaqueta «Muerte a las once» en un APK. A solas funciona sin internet; el modo en línea lo necesita. Los requisitos están al principio del script. La llave de firma y el APK no se guardan en el repositorio.

## Jugar en línea

«Muerte a las once» admite de 2 a 12 personas en iPhone, Android o computadora. Quien crea la partida comparte un enlace o un código de 5 letras. Los navegadores se comunican por servidores MQTT públicos y gratuitos (EMQX, HiveMQ y Mosquitto), sin cuentas ni servidor propio. Los mensajes no van cifrados de extremo a extremo e incluyen la solución: es un juego para amigos, no una competencia seria.

La página se publica con GitHub Pages desde la rama `gh-pages`, que contiene solo la carpeta `muerte-a-las-once`.

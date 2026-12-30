# juego-interactivo-para-cumpleanero

**Cinco pistas**: aventura retro en píxeles para un cumpleaños. Se recorre una casa de noche, se resuelven cinco acertijos y se abre un cofre con una sorpresa.

- `index.html`: el juego completo, en un solo archivo. Se abre directamente en el navegador, sin instalar nada (las fuentes vienen de Google Fonts).
- `muerte-a-las-once/index.html`: **Muerte a las once**, juego de casos policíacos, con el mismo estilo. Son 42 casos en diez lugares (mansión, museo, hotel nevado, teatro, puerto, tren nocturno, circo, hospital, canal de tele y banco) y ocho delitos: asesinato, robo, secuestro, atentado, incendio, envenenamiento, falsificación y chantaje. Cada lugar tiene sus salas, su gente y sus pasadizos; cada delito, su escena y sus seis medios. En Novato el juego descarta por ti; en Detective y Leyenda solo da los hechos, y quien juega relaciona rastros, cuartos y personas. La solución se genera al azar en cada partida: tres tipos de engaño (dos dicen estar en la misma sala, el reloj miente, o alguien vio vacía la sala del culpable), seis trampas y seis sucesos. Se escoge entre doce detectives (y dos por ganar), cada uno con su talento, y tres dificultades. Los invitados cuentan chismes y solo miente quien lo hizo. Hay caso del día, logros, récords y seis finales. En línea se juega en equipo, compartiendo pistas y velas, o en carrera. La imagen usa WebGL2 (luces con sombra, reflejos, lluvia, niebla) con calidad ajustable y una versión 2D para aparatos que no lo tienen; llena la pantalla y puede jugarse en horizontal. Los sonidos grabados están en `sonidos.js`, con sus créditos en `sonidos.md`.
- `descartado/torre-de-pastel.html`: primera versión, un juego de apilar pisos de pastel que no se usó.

## Personalizar

En `index.html`, el objeto `GIFT` al principio del script contiene el nombre, el mensaje final, la firma y el aspecto de los dos personajes (índices de `LOOK`). Con `ready: false` aparece un botón para rellenarlo desde la propia página.

## Controles

Tocar o hacer clic para caminar y mirar objetos; o flechas (WASD) y barra espaciadora.

## No sueltes la luz

`no-sueltes-la-luz/index.html`: terror y misterio cooperativo, de 1 a 12 personas. Cinco niveles con reglas distintas, cofres con tesoros (o con dientes) y un espíritu por descubrir. Quien queda a oscuras se levanta cuando alguien del equipo se acerca.

## Rumbo al Mictlán

`rumbo-al-mictlan/index.html`: acción mexicana por cuartos al azar, de 1 a 8 personas. Se robaron la ofrenda y hay que recuperar sus diez piezas en 20 niveles: diez mundos, del mercado al Mictlán, cada uno con su truco, sus monstruos y su jefe. En cada nivel hay que cumplir tres encargos: un minijuego que no se repite en toda la partida (arrear gallinas, armar tacos, repetir la marimba, empujar piedras, cruzar el río, esconderse, escoltar la carga, llevar la flama, guiar ánimas, descubrir al ladrón o escapar, romper la piñata, girar espejos, armar el memorama…) y dos peleas que rotan entre siete (oleadas, duelo, abrir jaulas, defender la ofrenda, prender velas, alcanzar al ladrón o aguantar los cohetes) y se ponen más difíciles nivel con nivel, para abrir la puerta del final, donde siempre espera un guardián o un jefe. Hay lotería (en el nivel 3), puesto con regateo, curandera y 28 poderes, de los que caben cuatro a la vez. Al perder se puede seguir desde el último mundo. Al bajar se escoge entre dos caminos, uno tranquilo y otro peligroso con mejor premio. Cada nivel esconde un cuarto secreto y una sorpresa (el tamalero, el trato del Charro Negro, un entierro…). Cada personaje tiene una habilidad que se recarga; hay 16 combinaciones de poderes, 16 logros, tres personajes por ganar, reto del día y cuatro finales. Quien cae se levanta si alguien se queda a su lado o cuando el equipo limpia el cuarto, y dos habilidades seguidas hacen un ataque en pareja. Llena la pantalla y se juega en vertical u horizontal. Encima del dibujo en Canvas 2D lleva una capa WebGL2 con materiales, luces, niebla, partículas y reflejos; en Mochila se escoge calidad baja, media, alta o automática y se ven los cuadros por segundo. Sin WebGL2 se ve en baja. Celular: se arrastra un dedo para caminar y dispara en automático; un toque corto dispara hacia ese punto y un deslizamiento rápido esquiva. Teclado: WASD, flechas o ratón, Shift para esquivar, Q para la habilidad y espacio para los cohetes. `abajo-no-hay-nadie/` solo redirige aquí (era su nombre anterior).

Hay 18 personajes, cada uno con su ventaja y sus frases (del ranchero y la abuela al perro del barrio, el tamalero, la tehuana, el viejito danzante, el organillero y Doña Quesadillas). Entre los monstruos salen leyendas: el chaneque, la mano peluda, el ahuízotl, el nahual, la lechuza, la tzitzimitl, La Llorona o el Charro Negro. La primera vez se cuenta su historia y queda guardada en la Mochila.

`rumbo-al-mictlan/sonidos.js` trae los sonidos grabados: marimba, animales y ambiente. Los personajes hablan con globos y un murmullo retro propio (se quita desde la Mochila). Los créditos y licencias están en `rumbo-al-mictlan/sonidos.md`. Si no carga, el juego usa tonos simples.

## App de Android

`android/construir.sh <carpeta del juego>` empaqueta cada juego en su propio APK. A solas funciona sin internet; el modo en línea lo necesita. Los requisitos están al principio del script. La llave de firma y el APK no se guardan en el repositorio.

## Jugar en línea

«Muerte a las once» y «No sueltes la luz» admiten de 2 a 12 personas, y «Rumbo al Mictlán» de 2 a 8, en iPhone, Android o computadora. Quien crea la partida comparte un enlace o un código de 5 letras. Los navegadores se comunican por servidores MQTT públicos y gratuitos (EMQX, HiveMQ y Mosquitto), sin cuentas ni servidor propio. Los mensajes no van cifrados de extremo a extremo e incluyen la solución: es un juego para amigos, no una competencia seria.

La página se publica con GitHub Pages desde la rama `gh-pages`, que contiene «Muerte a las once» en la raíz y los otros dos juegos en línea en sus carpetas.

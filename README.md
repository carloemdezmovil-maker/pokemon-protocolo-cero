# BASE DE SKY

**Creada por [Skyflyer](https://twitter.com/Sky_fangames) y [DPertierra](https://github.com/dpertierra)**
**En colaboración con [Zik Sánchez](https://x.com/Zik_pkm)**

## Base de Pokémon Essentials en Español creada sobre la versión 21.1

### [DESCARGAR BASE](https://skyfangames.blogspot.com/2024/01/base-de-sky.html)

### [WIKI DE LA BASE](https://la-base-de-sky-wiki-1070f3.gitlab.io/)

### Generador visual de wiki para tu juego

`ruby wiki/generate.rb` abre un asistente para crear una wiki web estática de tu juego.
Incluye Pokédex, movimientos, habilidades, objetos, ubicaciones y una guía de combates.
Con `ruby wiki/generate.rb --configure` puedes configurar modos de juego, variantes de
entrenadores, tipos iniciales, contenido visible y apariencia desde el navegador.
El generador localiza el juego por `mkxp.json` y compila los PBS sin iniciar el juego.

La guía completa está en [`wiki/README.md`](wiki/README.md) y en la
[wiki de La Base de Sky](https://la-base-de-sky-wiki-1070f3.gitlab.io/pages/generador-wiki.html).

### AÑADIDOS V 1.3.2

- El menú de pausa tiene una nueva opción "Controles" que abre el menú de teclas del motor (F1) sin salir del juego.
- Se pueden remapear Turbo, Buscar, Alt, Shift y Ctrl, tanto a teclas como a botones del mando.
- Se pueden configurar combinaciones de botones del mando para las acciones del motor (por ejemplo, para abrir el menú de teclas).
- El turbo se activa solo con Alt por defecto, ahora que Alt se puede asignar al mando.
- Se leen los archivos de keybindings v4: cualquier acción personalizada se resuelve por su nombre desde el archivo, y las acciones nuevas reciben sus valores por defecto.
- Los puentes (TerrainTag 15) ya no necesitan eventos para que el jugador pase por encima o por debajo: el juego lo decide solo. Se siguen configurando desde los tilesets.
- Se agregan los comentarios de evento `s:Bridge_up` y `s:Bridge_down` para que los eventos, además del jugador, puedan estar sobre o bajo un puente al mismo tiempo.
- El comentario `s:doppelganger` ya no exige un sufijo: ahora es opcional.
- Se agrega el parámetro `NationalDexAfter` al PBS de pokemon.txt, para ubicar un Pokémon en una posición concreta de la Pokédex Nacional sin desordenar la Regional.
- Se agrega la opción de debug desde Zed, además de VSCode.
- Se agregan las habilidades de Mega Tatsugiri y Mega Heatran.
- Ímpetu Tóxico ahora duplica el Ataque físico (antes aumentaba un 50% la potencia).
- Se corrigen Tatsugiri y Dondozo: apuntar al Tatsugiri que está dentro de la boca de un Dondozo golpea al Dondozo, y el Dondozo con un Tatsugiri dentro ya no cuenta como dos objetivos al repartir el daño.
- Se agregan movimientos de tutor nuevos para Zangoose y Terrakion.
- Se actualiza el motor (MK) con correcciones y soporte para las acciones personalizadas y las combinaciones de teclas del mando.
- Se corrige que los followers se bugearan al bajar una escalera lateral.
- La Pokédex del PC muestra la entrada del Pokémon que estás sosteniendo y no la del que está debajo.
- Ya no crashea al liberar un Pokémon sostenido y después seleccionar el hueco en la caja.
- La PC ya no dice que seguís sosteniendo un Pokémon después de pasarlo al equipo.
- Los Regalos Misteriosos ya no piden valores de plugins que no están instalados.
- El timer del concurso de bichos ya no queda atado al turbo.
- Ya no queda un softlock después de un combate por la diferencia de velocidades del turbo dentro y fuera de combate.
- El sonido al moverte por los objetos de la mochila ya no se reproduce dos veces ni se escucha cortado.
- La animación del interruptor del menú de opciones ya no se frena por los cuadros de texto generados.
- Se corrige la predicción de fallo de movimientos de la IA.
- La Data Page muestra bien los métodos evolutivos de todos los Pokémon.
- Se corrigen los métodos de evolución por intercambio con objeto y las evoluciones regionales.
- Se corrige un crash con Palma Rauda cuando el objetivo iba a cambiar o usar un objeto.
- Se corrige la habilidad Fuerte Afecto, que no subía las estadísticas cuando correspondía.
- Se corrige un error de Plegaria Vital.
- Se corrige el compilador al redefinir parcialmente una forma que ya existe.
- Se corrigen varios textos.

### AÑADIDOS V 1.3.1

- Se actualiza el número de versión del juego (pantalla de título y título de la ventana).
- La versión publicada ya no bloquea el modo debug: la 1.3.0 se liberó con `scripts_combine.rb --release`, que lo dejaba bloqueado.

### AÑADIDOS V 1.3.0

- Se agrega el generador visual de wiki: `ruby wiki/generate.rb` arma la wiki del juego (Pokédex, movimientos, habilidades, objetos, ubicaciones y guía de combates) sin necesidad de iniciarlo.
- Se agrega un ejecutable nativo de Linux (sin Proton) y la generación nativa para Mac (`ruby make_macos.rb`).
- Se pueden generar APKs de los juegos.
- Se pueden recargar scripts y plugins sin reiniciar el juego (F12).
- Se agrega un debugger real desde VSCode.
- Se agrega soporte de vibración en los mandos.
- Se agrega soporte de audio .opus, con el conversor `tools/ogg2opus.rb`.
- Se implementa el sistema de super shiny del DBK y su visualización en la Pokédex.
- Mejoras importantes de la IA: decisiones, relevos, predicción de combate, bayas, hazards y megas.
- Se agregan los cambios de Pokémon Champions (Fuga, ataques, botón de escape y otros).
- Se agrega soporte para leer los PBS en JSON.
- Se puede exportar todos los textos de los eventos a un JSON.
- Se agregan nuevos AbilityHandlers (HealingPower, Monotema y el cruce de Protecciones).
- Se agregan las habilidades Protección Aural, Impulso Anguila y Crin de Fuego.
- Se puede evolucionar a una forma alternativa indicando el ID, con mejoras del FormChanger y formas alternativas de Pikachu.
- Se pueden mandar huevos a la caja.
- Se agrega el buscador con la tecla F en el editor de animaciones y en el menú debug de interruptores y variables.
- Se agrega el acceso directo para abrir la base en Maker Studio.
- Se aceleran la carga de mapas, la actualización de sprites, el inicio de las batallas, el overworld y el renderizador de mapas.
- Se agrega un sistema de pruebas automatizadas headless y tests de arity.
- Se avisa por Discord cuando se crea un release y cuando falla una pipeline.
- El turbo ya no se come los waits, los event touch ni los fundidos a negro, y puede ir más rápido en combate que fuera de él.
- Se puede bloquear y desbloquear el turbo desde el código, y hay opción de desactivarlo solo en combate.
- Se agrega la opción de desactivar los climas continuos.
- Se agregan las traducciones que faltaban: glosario de ataques y habilidades, descripciones de habilidades, movimientos y objetos, categorías de la Pokédex y tipos en todos los idiomas.
- Se actualiza el motor con varias correcciones y mejor compatibilidad con Mac.
- Se normalizan las extensiones de archivo a minúsculas para evitar problemas en Linux y Android.
- Se corrigen errores de volumen, del clima, de las sombras, del F12 y de la carga de gráficos.
- Se corrigen AllySwitch, Autotomía, CUDCHEW, Megasolar y otras habilidades.
- Se corrigen el PokéVial, el PC, la guardería y la incubadora.

### AÑADIDOS V 1.2.1.1

- Se corrige el editor PBS del menú debug: ahora muestra el sprite del Pokémon y ajusta bien el tamaño de la pantalla.
- Correcciones en las mazmorras (Dungeons).
- Se actualiza la pantalla de título.

### AÑADIDOS V 1.2.1

- Mejoras al menú de opciones: nuevas opciones con flechas, opciones que van en ciclo, Sí/No como interruptor y páginas en los submenús.
- El daño y la curación se pueden mostrar con números.
- La barra de vida admite colores, degradado y un porcentaje de corte configurable.
- Los colores de los textos y los iconos de los tipos se pueden cambiar desde las constantes.
- Se pueden nombrar las formas regionales desde el PBS.
- Se agrega el plugin de huellas en la arena.
- Se agregan las habilidades Dragonize (Mega Feraligatr), Salpicante y Turbotaladro, y las habilidades iniciales de las megas del Z-A.
- Se agrega la opción de configurar el signo de los números de daño.
- Se pueden leer los créditos desde un archivo `credits.txt`.
- Se puede abreviar el mensaje al aprender movimientos y no mostrar el recordatorio de movimientos.
- Se puede ocultar una especie o forma concreta de la Pokédex con una opción del PBS.
- La Pokédex muestra los Pokémon shiny.
- Se puede evolucionar a formas alternativas indicando el ID de la forma.
- Al mandar un Pokémon al PC se guarda el objeto equipado, y hay opción de guardar el objeto en la mochila al capturar.
- Se agrega el enlace a la wiki de la base.
- Se muestra el mensaje de "muy poco eficaz" y "hipereficaz" en los movimientos.
- El turbo ya no se come los fades ni los eventos de contacto.
- Se agrega la versión de la base en la consola de debug y la validación de versión del Plugin Manager.
- Se agregan Event Handlers al iniciar la partida, un método para dar medallas y otro para el multiplicador de estadísticas en combate.
- Se agregan nuevas reglas de batalla y se corrigen MERCELESS, SUPERLUCK, BATTLEARMOR, Booster Energy, Paleosintesis, las habilidades de Koraidon y Miraidon, Hierba Blanca, Neutralizing Gas, AbilityShield y Supreme Overlord.
- Se agregan OW de Silicobra y Exeggutor Alola, mejores escaleras laterales en el tileset, back sprites de Furfrou (gráficos de prodigal96) y followers de Onix, Kingler y Kabutops.
- Se actualizan los iconos de Pokémon, incluidos los shiny y los de las megas.
- Se corrigen el expshare, el PokéVial, los intercambios desde el PC y las dobles batallas.
- Se corrige el error de los EVs con más de tres dígitos y el de los sprites que quedaban invisibles en combate.
- Se corrigen las habilidades de Ogerpon, el Dojo de Batalla, los Pokémon oscuros y el dado trucado.
- Se corrigen los puentes de la Ruta 2 y el evento Doppelgänger de la Ruta 3.

### AÑADIDOS V 1.2.0.1

- Corrige un error con las tiendas.

### AÑADIDOS V 1.2.0

- Componentes de UIs para mayor compatibilidad con Essentials 22
- Nuevo menú de opciones customizable con paginas
- Cambios en la implementación de ataques, habilidades, objetos de 9na en base a los cambios de Maruno para Essentials 22
- Se agregaron constantes para el posicionamiento en las UIs para mayor facilidad en edición de UIs
- Agrega la opcion de hacer show choices con imagenes
- Agrega las megas del Z-A
- Mejoras y correcciones para el script de turbo
- Mejoras para los buscadores en los menus de debug y en la dex
- Actualizaciones de plugins propios de la base como el MUI o la Dex Avanzada
- Agrega buscador en el posicionador de Sprites
- Agrega script para exportar informacion de utilizacion de variables y switches en eventos
- Hace que la nevada pueda ser su propio clima y no que pise el Granizo
- Agrega una constante para que sea más fácil editar la velocidad por defecto del jugador
- Agrega más colores posibles para los textos
- Al hacer un golpe crítico ahora sale el texto en naranja
- Agrega muchos INTL que faltaban y correcciones de textos
- Agrega script para modo de Minimal Grinding (sin EVs/IVs)
- Agrega funcionalidad de carteles de ciudades y rutas customizable (Reemplaza la necesidad del plugin de letreros de Jess)
- Agrega funcionalidad del Plugin de escaleras laterales dentro de la base
- Mejoras varias en scripts (rendimiento y legibilidad de código)

### AÑADIDOS V 1.1.2

- Refactor del BetterMoveRelearner.
- Agrega opción de LoseText_F en el PBS de los trainers, este texto será usado cuando un trainer pierda cuando el jugador esté con el personajes femenino.
- La incubadora ahora permite elegir los huevos desde el PC
- Agrega opción para asignarle un estado a N Pokémon del equipo, puede ser en orden o aleatorio, se puede poner una probabilidad y además tiene en cuenta inmunidades por tipos o habilidades.
- Al abrir la Pokedex desde el menú del equipo ahora, haciendolo con una forma alterna abre la Pokédex de esa forma.
- Agrega opción para ordenar la caja del PC.
- Agrega opción para buscar un Pokémon en la PC pulsando la W.
- Correcciones pokedex quick access desde el PC.
- Agrega opcion de pokevial infinito.
- Agrega nombre de MT al encontrar una MT.
- Agrega opcion fondo terreno y fondo TR a la vez.
- Validacion para evitar crasheos Triple Axel DBK.
- Correccion fiebre dorada.
- Correcciones expshare, especialmente en nuevas partidas.
- Correcciones NPC Random y Monotype.
- Helper para ver si el primer pokemon del equipo es una especie en particular.
- Actualizacion de las Luka's Scripting Utilities.
- Agrega opcion de activar el turbo solo en combates.
- Opción para asignarle un estado a N Pokémon del equipo.
- Correcciones IA movs Paldea y Hisui.
- Actualizada la pantalla de título de la base.
- Actualiza MK


### AÑADIDOS V 1.1.1

- Múltiples correcciones de bugs
- Agrega una opcion para que las MOs sean olvidables
- Opcion para activar el expshare por evento y no al inicio de la partida
- Actualización del MK
- Corrección de errores en joiplay
- Cambios de textos para que se adapten mejor a la UI
- Mejoras en el scripts_combine y scripts_extract
- La tecla SPECIAL (D) también cerrará el menu de objetos registrados basicamente conviertiendo la D en un toggle de este menú

### AÑADIDOS V 1.1.0

- Modificaciones de la mochila. Ahora incluye la posibilidad de ordenar los objetos, buscar uno escribiendo su nombre e incluso señalar objetos favoritos.
- Más validaciones para las animaciones de ataques.
- Se ha rehecho completamente el sistema de Regalo Misterioso. Ahora permite crear regalos por internet con contraseña, aparte de muchas mejoras.
- Mejoras en el movimiento del jugador, ahora se mueve con solo darle tap a las teclas.
- Correcciones en el precio de venta de algunos objetos, de acorde a las nuevas generaciones.
- Mejoras en el PluginManager para que detecte cuando se agregan o eliminan carpetas.
- Corrección de stats de mega Scizor.
- Agregado que si se libera a un Pokémon con un objeto equipado, el objeto se guarda en la mochila.
- Cambios en el NPC configurador del random del mapa de Scripts.
- Agrega opción de usar las MOs sin aprenderlas.
- Agrega posibilidad de flag Kicking en el PBS de moves.txt y metodo kickingMove? para saber si es un movimiento de patadas.
- Cambia el precio de venta por defecto de 1/2 a 1/4 del precio de compra, de acuerdo a los cambios en BDSP y SV.
- Agrega opción en el NameBox para que el color del cuadro sea independiente del del text box y tambien definir distintos Skins para distintos NPCs.
- Corrección en el tiempo mostrado al guardar partida, independientemente del turbo.
- Correcciones en el Buscasalvajes.
- El Buscasalvajes ahora está ordenado por probabilidad de aparición
- El buscasalvajes ahora mostrara la silueta del Pokémon en negro para Pokémon no vistos, el icono en escala de grises para Pokémon vistos pero no capturados y el icono a color para los Pokémon capturados.
- Opción para que los objetos consumibles, como bayas, gemas, banda focus, etc. se restauren luego del combate, esto viene por defecto desactivado, para activarlo hay que cambiar la constante `RESTORE_HELD_ITEMS_AFTER_BATTLE` a true
- Actualiza Ladrón a los cambios de 9na.
- Opción para liberar todos los Pokémon de una caja de una sola vez, sus objetos se guardan en la mochila.
- Correcciones al recibir Huevos ahora siempre ofrecerá meterlos a la incubadora si la tienes y ésta tiene espacio disponible.
- Correcciones para la congelación de Hisui.
- Se incluye la Ruby Standard Library (RSL) esto es un compilado de librerias de código que podrán importar en sus scripts para facilitarse distintas cosas, por ejemplo puede importar la libreria de JSON para manejar este tipo de archivos con mayor facilidad. Pueden encontrar mas información [aquí](https://ruby-doc.org/3.3.0/standard_library_rdoc.html)
- Corrección de crash al agregar huevos teniendo la incubadora registrada.
- Agrega opción de desactivar el vsync al menú de opciones.
- Corrección del movimiento Throat Chop
- Cambios menores de traducciones.
- Pequeños arreglos menores.

### AÑADIDOS V 1.0.8

- Añadido buscador instantáneo en la Pokédex al pulsar la tecla D.
- Arreglado el movimiento por los ataques de la Dex ampliada.
- Arreglado error que saltaba en la Incubadora.
- Añadidas validaciones para evitar errores si no se usan bases en combate.
- Actualización de plugins de la base y añadido uno que se borró en la anterior versión por error.
- Actualización de los iconos de todos los Pokémon de Paldea.
- Arreglado bug con los árboles de bayas, que no desaparecían al recogerlas.
- Pequeños arreglos menores.


### AÑADIDOS V 1.0.7

- Mejoras en el script de la dex avanzada, ahora permite moverse en el listado de movimientos manteniendo pulsada las flechas y con la A y la D para moverse de 4 en 4.
- Corrección en el script del Pokevial, no agregaba nuevas cargas cuando el vial aun contenia cargas.
- Arreglados los métodos de evolucion para Applin -> Dipplin y Duraludon -> Archaludon
- Corregido error con las bayas, que no mostraban gráfico al plantarlas.
- Se agregó una opción para desactivar el nuevo repartir experiencia.
- Corrección de los movimientos Tajo Metralla y Hachazo Pétreo
- Correcciones en el script del turbo.
- Añadida la opción de tener mapas sin reflejo, pudiendo definirlos en Settings.
- Actualizada la Pokédex, ahora con opción de buscar con la D un Pokémon rápidamente.
- Arreglado error de la Pokédex, que no mostraba sprites animados dentro de ella (solo si tienes el script).
- Añadidas todas las formas de Pikachu coqueta y de Pikachu con la gorra de Ash.
- Arreglados errores en las formas de Vivillon, que no terminaban de cuadrar.
- Actualización de sprites de huellas de Pokémon para la Pokédex.
- Actualización de varios scripts de la base a la última versión.
- Eliminados archivos innecesarios de la base.
- Correcciones de algunos sprites de OWs.
- Pequeños arreglos menores.


### AÑADIDOS V 1.0.6

- Añadidas las evoluciones faltantes de Pokémon de Hisui y de Paldea en el PBS de Pokémon.
- Corregido error en los sprites de Basculegion hembra.
- Correcciones a los íconos de status en la party y en combate.
- Agrega métodos de evolución para los Pokémon que deben evolucionar a una forma random (Dunsparce y Tandemaus).
- Actualizada la Pokédex avanzada con varias mejoras.
- Añadida compatibilidad de la opción de mostrar el gráfico de un Pokémon en un recuadro con los sprites animados.
- Añadido NPC en Pueblo Inicio que sirve de ejemplo sobre cómo mostrar el grito de un Pokémon.
- Cambia el método de entrada por defecto al teclado en lugar del cursor.
- Solo muestra el boton de "Buscar actualizaciones" en la pantalla de carga si el Plugin "Pokemon Essentials Game Updater" está instalado.
- Arreglados los colores del texto cuando te derrotan y te mandan al centro Pokémon.
- Cambio a la Super Cápsula, ahora avisa que el Pokémon ya tiene esa habilidad y no consume el objeto.
- Se corrigió un error en el script de la Mochila que mostraba el icono de congelado en lugar de debilitado.
- Se corrigió un error en el script del recordador de movimientos que generaba crasheos si el pokemon no tenia movimientos para recordar.
- Correcciones menores de textos.


### AÑADIDOS V 1.0.5
- Actualizados los OWs de Archaludon y las tres líneas evolutivas de starters de Galar.
- Actualización del Plugin de Hotfixex a la versión 1.0.9.
- Corrección de errores en el Panel de experiencia múltiple.
- Actualización del script de Hotfixes.
- Actualizado el archivo de town map generator.
- Corrección de textos y faltas de ortografía.
- Pequeños arreglos menores.


### AÑADIDOS V 1.0.4
- Añadidas las Pokédex Regionales de todas las generaciones (por defecto solo salían la de Kanto y Johto).
- Añadidos NPCs en la planta baja de la casa del prota que muestan funciones de texto extra.
- Corregido un bug al ver los datos de un Huevo.
- Añadido script para la Incubadora, con NPC de ejemplo al lado de la Guardería.
- Añadido script para hacer mejores movimientos random de NPCs con eventos de ejemplo en "Ruta 4 Carril Bici" (mapa 40).
- Modificado el combate contra Brock para ver cómo poner una forma regional a un Entrenador.
- Añadido en Pueblo Inicio un NPC que te explica cómo activar el "debug passability".
- Añadida pantalla de título a la base para hacerla más customizada.
- Añadidos nuevos NPCs en los mapas de la base con ejemplo de uso de más utilidades.
- Corrección de textos en inglés.
- Pequeños arreglos menores.


### AÑADIDOS V 1.0.3

- Corregido error con las mentas que no mostraba el texto y no te dejaba ni confirmar ni cancelar el uso.
- Corregidos los íconos de debilitados y Pokérus en la party, mochila y datos.
- Corregido bug al coger bayas de un árbol de bayas.
- Mejoras para el NameBox aportadas por dracrixco (mostrar el nombre de quien habla).
- Se agrega el shout (mensajes en modo grito) adaptado a la versión 21.1 (por dracrixco).
- Añadidos iconos faltantes de Pokémon de Paldea variocolor.
- Pequeños arreglos menores.


### AÑADIDOS V 1.0.2

- Añadido el OW de Archaludon.
- Arreglo del script de cámara (en settings no estaba bien definido el switch que usa).
- Mapa de Intro colocado el primero, que se había metido dentro del mapa de la Ruta 1.
- Pequeños arreglos menores.


### AÑADIDOS V 1.0.1

- Añadido NPC que muestra un ejemplo del intercambio desde el PC (en Condominio Lugano).
- Añadidos créditos de los iconos de Paldea, que se habían traspapelado.
- Correcciones para incluir el modo random como Plugin.
- Se corregió que al presionar F3 no se abria la pantalla del Easy Debug.
- Se agregó un NPC de configuración del random en el mapa de Plugins.
- Arreglado el NPC que te da la Bicicleta.
- Mejoras del map exporter, se guardan en una carpeta aparte y no sobreescribe archivos.
- Correcciones a la congelacion de hisui, que crasheaba el juego. Se ha puesto que por defecto no esté activa (configurable en settings).
- Modificación del switch del Fancy Camera por otro, por comodidad.
- Añadido en la carpeta del proyecto un acceso directo a la carpeta donde se guarda la partida y las capturas de pantalla.
- Añadidos algunos sprites de OWs que faltaban.
- Añadidos eventos en el Mapa de Scripts para dar soporte a futuros scripts.
- Corrección de la habilidad de Minior.
- Añadidos iconos Shiny de Pokémon de Paldea (aún faltan la mitad).
- Actualización en los botones de correr y abrir el menú.
- Corrección en el MultiExp Panel.
- Corrección de traducciones.
- Pequeños arreglos menores.


### AÑADIDOS V 1.0

- Pokedex Avanzada [Ver detalles](https://reliccastle.com/resources/1380/)
- Debug Passability, para ver la pasabilidad de los tiles (adaptado a esta versión) [Ver original](https://www.pokecommunity.com/threads/debug-passibility-script-find-mapping-mistakes-yourself.352886/)
- Easy Debug Terminal con F3 [Ver detalles](https://reliccastle.com/resources/1094/)
- Animaciones de ataques actualizadas (Ver. 20.04.2022) [Ver detalles](https://www.pokecommunity.com/threads/gen-8-move-animation-project-last-update-2022-04-20.446303/)
- Enhanced Pokémon UI [Ver detalles](https://reliccastle.com/resources/1387/)
- Cápsula para cambiar de habilidad [Ver detalles](https://reliccastle.com/resources/1137/)
- Debug List Search [Ver detalles](https://reliccastle.com/resources/1460/)
- Mejoras del Sistema de Almacenamiento [Ver detalles](https://reliccastle.com/resources/1310/)
- Mostrar Pokémon en cuadro de información [Ver detalles](https://reliccastle.com/resources/1436/)
- Fondos para el pokegear [Ver detalles](https://reliccastle.com/resources/1321/)
- Sprites de Pokémon de 5 a 8 gen actualizados [Ver detalles](https://reliccastle.com/resources/1469/)
- Multiple exp panel [Ver detalles](https://reliccastle.com/resources/1327/)
- Flechas en las puertas al salir de edificios (adaptado a esta versión) [Ver detalles] (https://newpokeliberty.blogspot.com/2017/05/autor-original-xavierux-hoy-os-traigo.html)
- Ver los Pokémon salvajes de la ruta (adaptado a esta versión) [Ver detalles] https://reliccastle.com/resources/658/
- Nuevas funciones para mover la cámara de forma más fluida [Ver detalles] (https://reliccastle.com/resources/1466/)
- Opción de exportar los mapas del juego como png [Ver detalles] (https://reliccastle.com/resources/184/)
- Rep exp desde el equipo adaptado a V21 [Ver detalles] https://newpokeliberty.blogspot.com/2020/06/repartir-experiencia-55.html
- Pokévial [Ver detalles] https://reliccastle.com/resources/405/
- Ataques, habilidades e Items de 9ª Gen [Ver detalles] https://reliccastle.com/resources/1101/
- Intercambiar Pokémon desde el PC [Ver detalles] https://reliccastle.com/resources/1417/
- Reordenador del tileset [Ver detalles] https://reliccastle.com/resources/794/
- Ver los IVs y EVs [Ver detalles] https://reliccastle.com/resources/1328/
- Acceder a las estadísticas del Pokémon desde la pantalla de olvidar un movimiento, presionando la Z.
- Mejor recordador de movimientos, muestra MTs y no se cierra luego de enseñar cada movimiento
- Opción de no mostrar los pies del jugador al pasar de un tile de hierba a otro.
- Mostrar pasos para abrir huevo en datos del huevo.
- Repelente Infinito como objeto clave.
- Acceso directo a la pokédex desde el menu del pokemon y desde el PC.
- Turbo con 3 velocidades, tanto para combates como para el juego en general, arriba a la izquierda muestra la velocidad al cambiarla.


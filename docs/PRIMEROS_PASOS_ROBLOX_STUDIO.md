# Primera sesión en Roblox Studio — Islas Cambiantes

No necesitas haber jugado Roblox ni saber programar para probar esta primera versión. Acordamos trabajar así: te entregaré un **ZIP con una copia del juego lista para abrir en Roblox Studio**; tú la probarás en tu computadora y me contarás qué pasó o qué te gustaría cambiar.

## Qué contiene esta entrega

La prueba se llama **Encuentra las tres luces**. Es una isla pequeña donde recoges tres luces, enciendes el faro y reclamas cinco semillas de prueba. Puedes jugar en solitario; si más adelante la probamos con varios jugadores, el objetivo será compartido.

El ZIP incluye:

- `IslasCambiantes_Prueba.rbxlx`: el Place que abrirás en Roblox Studio.
- `LEEME.txt`: instrucciones breves para abrirlo y probarlo.
- `fuente/`: los scripts y la configuración del proyecto para futuras mejoras.

Es una prueba local. No incluye tienda, compras, guardado de progreso, teletransporte ni publicación pública.

## Cómo abrirlo en Windows

1. Descarga el ZIP y usa el Explorador de archivos de Windows para **Extraer todo**. No intentes abrir el Place directamente desde dentro del ZIP.
2. Abre Roblox Studio e inicia sesión si te lo solicita.
3. En Roblox Studio, elige **File → Open from File…** (en español puede aparecer como **Archivo → Abrir desde archivo…**).
4. Busca la carpeta donde extrajiste el ZIP y selecciona `IslasCambiantes_Prueba.rbxlx`.
5. Espera a que aparezca la isla en el área central de Studio. Para jugar, pulsa **Play** en la barra superior.
6. Camina hacia las luces y pulsa **E** cuando aparezca el aviso. Después de recoger las tres, ve al faro y pulsa **E** para reclamar las semillas.
7. Cuando termines, pulsa **Stop**.

No hace falta copiar ni pegar scripts, crear objetos, usar una herramienta adicional ni publicar nada. Los scripts ya están dentro del Place.

## Si no encuentras “Open from File”

Desde la pantalla inicial de Studio, busca **File/Archivo** en la parte superior. Si Studio ya tiene otro proyecto abierto, usa ese mismo menú para abrir el archivo local. También puedes enviarme una captura de la ventana (sin incluir información privada de tu cuenta) y te indico dónde hacer clic.

## Si algo falla

- **No abre el archivo:** confirma que primero extrajiste el ZIP y que seleccionaste el archivo `.rbxlx`, no el `.zip` ni uno de los `.lua`.
- **Ves la isla, pero aún no estás jugando:** pulsa **Play**. El modo de edición y la partida son vistas distintas.
- **No aparece el aviso de interacción:** confirma que estás en modo **Play** y acércate más a la esfera o al faro.
- **No se actualiza el objetivo:** prueba recoger las tres luces; la misión solo se completa cuando las tres desaparecen.
- **Studio muestra un error:** abre **View → Output** (Vista → Salida), copia el mensaje rojo completo y compártelo aquí. No hace falta que intentes corregir el código por tu cuenta.

## Qué vamos a validar primero

1. Que el archivo abre sin errores en tu versión de Studio.
2. Que puedes aparecer en la isla y entender el objetivo.
3. Que las luces, el faro y el HUD responden correctamente.
4. Si la misión es fácil de seguir y agradable, incluso sin conocer Roblox.

A partir de lo que observes, corregiremos el Place y te pasaré la siguiente versión en otro ZIP. El diseño y la arquitectura completos están en [Islas Cambiantes — Diseño, arquitectura e ingeniería](ISLAS_CAMBIANTES_ROBLOX.md).

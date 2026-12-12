# Primera sesión en Roblox Studio — Islas Cambiantes

No necesitas haber jugado Roblox ni saber programar para probar el juego. El modo de trabajo acordado es recibir un **ZIP con un Place listo para abrir**, probarlo en Roblox Studio y contarme qué pasó o qué te gustaría cambiar.

## Esta versión: vertical slice 0.4

La experiencia tiene dos zonas graybox en un solo Place:

- **Puerto de Bruma:** zona segura con un tablón para iniciar el contrato.
- **Expedición:** una isla con tres fragmentos de luz, tres balizas y una salida.

El contrato **Reavivar los faros** funciona así: recoge una esfera marcada **LUZ · RECOGER**, llévala hasta una estructura distinta marcada **BALIZA · APAGADA** y entrégala. Repite hasta encender las tres balizas; después, sigue la señal de **SALIDA · EXTRAER**. Las ubicaciones de recogida y entrega están separadas intencionalmente; la esfera y la baliza más cercanas están a más de 41 studs de distancia.

Se puede completar en solitario o con hasta cuatro participantes. Cada persona puede volver al puerto por su cuenta y las demás pueden continuar. Al completar la misión, cada participante recibe cinco semillas de sesión. No se guardan al cerrar la prueba. Abandonar antes no da la recompensa de esa misión ni quita semillas anteriores.

Esta versión añade rótulos flotantes distintos para luces, balizas y salida, además de mensajes de confirmación en pantalla. El generador del mapa comprueba que los puntos de recogida no queden junto a las balizas.

El ZIP incluye el Place `.rbxlx`, una guía `LEEME.txt` y los scripts fuente. No hace falta copiar código, instalar herramientas ni publicar el juego.

## Abrirlo en Windows

1. Descarga el ZIP y en el Explorador de archivos de Windows selecciona **Extraer todo**. No abras el Place desde dentro del ZIP.
2. Abre Roblox Studio e inicia sesión si te lo solicita.
3. En Studio, elige **File → Open from File…** (en español puede aparecer como **Archivo → Abrir desde archivo…**).
4. Selecciona `IslasCambiantes_Prueba_0.4.rbxlx` dentro de la carpeta extraída.
5. Cuando termine de cargar, pulsa **Play** en la barra superior. En modo de edición estás mirando el escenario; el juego comienza al pulsar Play.
6. Camina hasta el tablón del puerto y usa el aviso de interacción. En teclado es **E**; Roblox muestra el botón apropiado para pantalla táctil o gamepad.
7. Recoge una esfera, llévala a otra ubicación y entrégala en una baliza. Repite hasta que la salida quede marcada como lista. Al terminar, pulsa **Stop**.

No publiques la experiencia. Para esta prueba no necesitas cambiar ninguna configuración de Roblox.

## Si algo falla

- **No abre el archivo:** extrae el ZIP y elige el `.rbxlx`, no el `.zip` ni uno de los `.lua`.
- **No sabes qué hacer:** acércate al tablón de contratos del Puerto de Bruma; el HUD explica el objetivo y el tablón ofrece el aviso de inicio.
- **Solo ves una esfera o una baliza:** busca el rótulo flotante; las luces se recogen y las balizas se activan en lugares separados.
- **Una baliza no se activa:** recoge una esfera primero; el HUD te lo indicará si no llevas una.
- **La salida sigue bloqueada:** comprueba que el contador marque tres balizas encendidas.
- **Studio muestra un error:** abre **View → Output** (Vista → Salida) y comparte aquí el primer mensaje rojo completo. No necesitas corregir el código por tu cuenta.

## Qué estamos validando

1. Que el archivo abra en tu versión de Studio.
2. Que recogida y entrega estén claramente en lugares distintos.
3. Que las luces, balizas, salida y retorno respondan con sus avisos visuales.
4. Que el progreso compartido funcione con una y varias personas.
5. Si el objetivo se entiende sin conocer Roblox.

El diseño completo está en [Islas Cambiantes — Diseño, arquitectura e ingeniería](ISLAS_CAMBIANTES_ROBLOX.md).

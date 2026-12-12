# Primera sesión en Roblox Studio — Islas Cambiantes

No necesitas haber jugado Roblox ni saber programar para probar el juego. El modo de trabajo acordado es recibir un **ZIP con un Place listo para abrir**, probarlo en Roblox Studio y contarme qué pasó o qué te gustaría cambiar.

## Esta versión: vertical slice 0.3

La experiencia tiene dos zonas graybox en un solo Place:

- **Puerto de Bruma:** zona segura con un tablón para iniciar el contrato.
- **Expedición:** una isla con tres fragmentos de luz, tres balizas y una salida.

El contrato, **Reavivar los faros**, funciona así: recoge una esfera luminosa, entrégala a una baliza apagada y repite hasta encender las tres. Después, usa la salida para terminar. Se puede completar en solitario o con hasta cuatro participantes. Cada persona puede volver al puerto por su cuenta; si quedan otras personas, pueden continuar. Al completar la misión, cada participante recibe cinco semillas de sesión. No se guardan al cerrar la prueba. Abandonar antes no da la recompensa de esa misión ni quita semillas anteriores.

Esta versión añade confirmaciones visuales al recoger y entregar objetos, al desbloquear la salida y al completar la expedición. Si intentas activar una baliza sin llevar una luz, el juego te explica qué falta.

El ZIP incluye el Place `.rbxlx`, una guía `LEEME.txt` y los scripts fuente. No hace falta copiar código, instalar herramientas ni publicar el juego.

## Abrirlo en Windows

1. Descarga el ZIP y en el Explorador de archivos de Windows selecciona **Extraer todo**. No abras el Place desde dentro del ZIP.
2. Abre Roblox Studio e inicia sesión si te lo solicita.
3. En Studio, elige **File → Open from File…** (en español puede aparecer como **Archivo → Abrir desde archivo…**).
4. Selecciona `IslasCambiantes_Prueba_0.3.rbxlx` dentro de la carpeta extraída.
5. Cuando termine de cargar, pulsa **Play** en la barra superior. En modo de edición estás mirando el escenario; el juego comienza al pulsar Play.
6. Camina hasta el tablón del puerto y usa el aviso de interacción. En teclado es **E**; Roblox muestra el botón apropiado para pantalla táctil o gamepad.
7. Recoge una esfera, entrégala en una baliza y repite hasta que la salida se active. Al terminar, pulsa **Stop**.

No publiques la experiencia. Para esta prueba no necesitas cambiar ninguna configuración de Roblox.

## Si algo falla

- **No abre el archivo:** extrae el ZIP y elige el `.rbxlx`, no el `.zip` ni uno de los `.lua`.
- **No sabes qué hacer:** acércate al tablón de contratos del Puerto de Bruma; el HUD explica el objetivo y el tablón ofrece el aviso de inicio.
- **Una baliza no se activa:** recoge una esfera luminosa primero. Si el HUD dice que ya llevas una, entrégala en una baliza apagada.
- **La salida sigue apagada:** comprueba que el contador marque tres balizas encendidas.
- **No sabes si una acción funcionó:** espera el aviso breve en pantalla y mira si cambió el contador o el brillo de la baliza.
- **Studio muestra un error:** abre **View → Output** (Vista → Salida) y comparte aquí el primer mensaje rojo completo. No necesitas corregir el código por tu cuenta.

## Qué estamos validando

1. Que el archivo abra en tu versión de Studio.
2. Que el inicio de la misión, las luces, las balizas, la salida y el retorno respondan.
3. Que el HUD confirme las acciones y explique interacciones inválidas.
4. Que el progreso compartido funcione con una y varias personas.
5. Si el objetivo se entiende sin conocer Roblox.

La siguiente iteración dependerá de esta prueba. El diseño completo está en [Islas Cambiantes — Diseño, arquitectura e ingeniería](ISLAS_CAMBIANTES_ROBLOX.md).

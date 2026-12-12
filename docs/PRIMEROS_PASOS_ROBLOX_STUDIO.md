# Primera sesión en Roblox Studio — Islas Cambiantes

No necesitas haber jugado Roblox ni saber programar para probar el juego. El modo de trabajo acordado es sencillo: recibirás un **ZIP con un Place listo para abrir**, lo probarás en Roblox Studio y me dirás qué pasó o qué te gustaría cambiar.

## Esta versión: vertical slice 0.2

La experiencia ya tiene dos zonas graybox en un solo Place:

- **Puerto de Bruma:** zona segura con el tablón para iniciar el contrato.
- **Expedición:** una isla con tres fragmentos de luz, tres balizas y una salida.

El contrato, **Reavivar los faros**, funciona así: recoge una esfera luminosa, entrégala a una baliza apagada y repite hasta encender las tres. Después, usa la salida para terminar. Se puede completar en solitario o con hasta cuatro participantes. Cada persona puede volver al puerto por su cuenta; si queda alguien en la expedición, puede continuar. Al completar la misión, cada participante recibe cinco semillas de sesión, que no se guardan al cerrar la prueba. Abandonar antes no da la recompensa de esa misión ni quita semillas anteriores.

El ZIP incluye el Place `.rbxlx`, una guía `LEEME.txt` y el código fuente de los servicios. No hace falta copiar scripts, instalar herramientas ni publicar el juego.

## Abrirlo en Windows

1. Descarga el ZIP y en el Explorador de archivos de Windows selecciona **Extraer todo**. No abras el Place desde dentro del ZIP.
2. Abre Roblox Studio e inicia sesión si te lo solicita.
3. En Studio, elige **File → Open from File…** (en español puede aparecer como **Archivo → Abrir desde archivo…**).
4. Selecciona `IslasCambiantes_Prueba_0.2.rbxlx` dentro de la carpeta extraída.
5. Cuando termine de cargar, pulsa **Play** en la barra superior. En modo de edición estás mirando el escenario; el juego comienza al pulsar Play.
6. Camina hasta el tablón del puerto y usa el aviso de interacción. En teclado es **E**; Roblox muestra el botón apropiado para pantalla táctil o gamepad.
7. Recoge una esfera, entrégala en una baliza y repite hasta que la salida se active. Cuando acabes, pulsa **Stop**.

No publiques la experiencia. Para una primera prueba no necesitas cambiar ninguna configuración de Roblox.

## Si algo falla

- **No abre el archivo:** extrae el ZIP y elige el `.rbxlx`, no el `.zip` ni uno de los `.lua`.
- **No sabes qué hacer en el juego:** acércate al tablón del Puerto de Bruma; el HUD explica el objetivo y el tablón ofrece el aviso de inicio.
- **Una baliza no se activa:** primero recoge una esfera luminosa y luego acércate a una baliza que siga apagada.
- **La salida sigue apagada:** comprueba en el HUD que el contador marque tres balizas encendidas.
- **Studio muestra un error:** abre **View → Output** (Vista → Salida) y comparte aquí el primer mensaje rojo completo. No necesitas corregir el código por tu cuenta.

## Qué estamos validando

1. Que el archivo abra en tu versión de Studio.
2. Que puedas iniciar la misión desde el puerto y regresar al terminar o abandonar.
3. Que el progreso compartido, la recompensa y el HUD funcionen sin errores con una y varias personas.
4. Si el objetivo se entiende sin conocer Roblox.

La siguiente iteración dependerá de esta prueba. El documento de diseño completo está en [Islas Cambiantes — Diseño, arquitectura e ingeniería](ISLAS_CAMBIANTES_ROBLOX.md).

# Primera sesión en Roblox Studio — Islas Cambiantes

No necesitas saber programar. El ZIP contiene un Place listo para abrir; no tienes que copiar ni pegar código.

## Versión 1.1 — estabilidad del bucle principal

La expedición tiene tres islas: **centro** (inicio), **oeste** (recoger esferas) y **este** (entregar en balizas). Sigue el rumbo del HUD: sin luz, ve al oeste; con luz, cruza al este. Enciende tres balizas para abrir la salida dorada.

Esta versión conserva la reducción de instancias de v1.0: se quitaron rótulos flotantes creados por los scripts, cuatro estructuras físicas de orientación y ocho soportes, además de los destellos temporales. En v1.1 el HUD muestra por separado **Luces** y **Balizas**: recoger una esfera debe subir el primer contador; entregarla, el segundo. El HUD y los prompts **E** siguen ahí; el servidor sigue controlando la misión y validando las interacciones.

Es una mejora de observabilidad basada en atributos que ya publica el servidor, no una corrección confirmada de la interacción ni del lag. No tenemos acceso a tu Roblox Studio para probarlo o perfilarlo.

## Abrirlo en Windows

1. Descarga el ZIP y elige **Extraer todo**. No abras el Place desde dentro del ZIP.
2. Abre Roblox Studio y elige **Archivo → Abrir desde archivo…** (en inglés, **File → Open from File…**).
3. Abre `IslasCambiantes_Prueba_1.1.rbxlx` desde la carpeta extraída.
4. Antes de **Play**, nota si el editor va lento. Luego pulsa **Play** y observa si el tirón dura solo al iniciar o continúa durante la partida.
5. Sigue el HUD y los caminos de color. Interactúa con **E**: inicia en el tablón, recoge una esfera al oeste y entrégala en una baliza al este. Tras recoger debe aumentar **Luces**; tras entregar debe aumentar **Balizas**.
6. Al terminar, pulsa **Stop**.

No publiques la experiencia.

## Si algo falla

- **No puedes recoger o entregar:** comprueba si aparece el prompt E cerca del objeto. Si aparece pero al pulsarlo no cambia el HUD/contador, abre **Vista → Salida** (**View → Output**) y envíame el primer error rojo; si no aparece, envíame una captura del lugar y del HUD.
- Dime cuál de estas situaciones ocurre: **(a)** al abrir el archivo, antes de Play; **(b)** solo en el momento de pulsar Play; **(c)** sigue durante toda la partida; o **(d)** tanto antes como durante Play.
- Si puedes, abre **Vista → Estadísticas de rendimiento** (**View → Performance Stats**) y envía una captura mientras ocurre. Para errores, abre **Vista → Salida** (**View → Output**) y comparte el primer mensaje rojo.
- Confirma también si aparece **E**, si puedes recoger, entregar y ver avanzar el contador.

No he ejecutado esta versión dentro de Roblox Studio. El diseño general está en [Islas Cambiantes — Diseño, arquitectura e ingeniería](ISLAS_CAMBIANTES_ROBLOX.md).

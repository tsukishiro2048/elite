# Primera sesión en Roblox Studio — Islas Cambiantes

No necesitas haber jugado Roblox ni saber programar para probar el juego. El modo de trabajo acordado es recibir un **ZIP con un Place listo para abrir**, probarlo en Roblox Studio y contarme qué pasó o qué te gustaría cambiar.

## Esta versión: vertical slice 0.5

La misión ahora tiene **tres islas distintas** conectadas por puentes:

- La **isla central** es el punto de inicio y regreso.
- Al **oeste** está la isla de luces, con los fragmentos que debes recoger.
- Al **este** está el santuario, con las balizas donde debes entregar esos fragmentos.

El contrato **Reavivar los faros** es: camina al oeste y recoge una esfera marcada **LUZ · RECOGER**; luego cruza de vuelta por el centro y sigue al este hasta una estructura marcada **BALIZA · APAGADA**. Repite hasta encender las tres y usa la salida del santuario. La distancia mínima entre cualquier esfera y cualquier baliza supera los 194 studs: ya no están en la misma isla ni en el mismo sitio.

Se puede completar en solitario o con hasta cuatro participantes. Cada persona puede volver al puerto por su cuenta y las demás pueden continuar. Al completar, cada participante recibe cinco semillas de sesión. No se guardan al cerrar la prueba.

El Place también muestra rótulos flotantes con el nombre de cada isla y el estado de los objetivos. El generador del mapa incluye una comprobación de distancia para prevenir que recogida y entrega vuelvan a quedar juntas.

## Abrirlo en Windows

1. Descarga el ZIP y en el Explorador de archivos de Windows selecciona **Extraer todo**. No abras el Place desde dentro del ZIP.
2. Abre Roblox Studio e inicia sesión si te lo solicita.
3. En Studio, elige **File → Open from File…** (en español puede aparecer como **Archivo → Abrir desde archivo…**).
4. Selecciona `IslasCambiantes_Prueba_0.5.rbxlx` dentro de la carpeta extraída. Comprueba el **0.5** del nombre para no abrir una versión anterior.
5. Pulsa **Play**. Camina al puente oeste para recoger, y luego cruza el centro hacia el puente este para entregar. En teclado se usa **E**; Roblox muestra el botón apropiado para pantalla táctil o gamepad.
6. Cuando termines, pulsa **Stop**.

No publiques la experiencia. Para esta prueba no necesitas cambiar ninguna configuración de Roblox.

## Si algo falla

- **No abre el archivo:** extrae el ZIP y elige el `.rbxlx`, no el `.zip` ni uno de los `.lua`.
- **Ves recogida y entrega juntas:** confirma que abriste `IslasCambiantes_Prueba_0.5.rbxlx`. En Explorer, los fragmentos están bajo `Workspace > IslasCambiantesPrototype > Expedicion > Fragmentos` y las balizas bajo `... > Balizas`.
- **Una baliza no se activa:** recoge una esfera primero; el HUD explica el requisito.
- **La salida sigue bloqueada:** comprueba que el contador marque tres balizas encendidas.
- **Studio muestra un error:** abre **View → Output** (Vista → Salida) y comparte aquí el primer mensaje rojo completo.

El diseño completo está en [Islas Cambiantes — Diseño, arquitectura e ingeniería](ISLAS_CAMBIANTES_ROBLOX.md).

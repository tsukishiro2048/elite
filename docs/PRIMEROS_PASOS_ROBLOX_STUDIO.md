# Primera sesión en Roblox Studio — Islas Cambiantes

No necesitas saber programar. El ZIP contiene un Place listo para abrir; no tienes que copiar ni pegar código.

## Versión 0.7: cómo orientarte

La expedición tiene tres islas conectadas por puentes de madera:

- **Centro:** punto de aparición y cruce.
- **Oeste:** recoge aquí las esferas de luz.
- **Este:** entrega las esferas en las balizas apagadas.

El personaje aparece mirando hacia el puente oeste. La ruta del HUD indica la siguiente zona; los letreros están pensados para verse solo al acercarte, en lugar de cubrir la escena a distancia. Sin luz en el santuario, vuelve al centro y cruza hacia el oeste. Con una luz, regresa al centro y cruza hacia el este. Enciende tres balizas para abrir la salida dorada.

**1 / 3** significa que ya encendiste una baliza y quedan dos. El prompt `E · Entregar luz` solo debe aparecer cuando llevas una esfera. La prueba permite de una a cuatro personas; las semillas no se guardan al cerrar Studio.

## Abrirlo en Windows

1. Descarga el ZIP y elige **Extraer todo** en el Explorador. No abras el Place desde dentro del ZIP.
2. Abre Roblox Studio.
3. Elige **Archivo → Abrir desde archivo…** (en inglés, **File → Open from File…**).
4. Abre `IslasCambiantes_Prueba_0.7.rbxlx` desde la carpeta extraída. Comprueba el **0.7** del nombre.
5. Pulsa **Play**. Sigue el texto del HUD, los letreros cercanos y los puentes. Para interactuar, usa **E**.
6. Al terminar, pulsa **Stop**.

No publiques la experiencia ni cambies la configuración de Roblox para esta prueba.

## Si algo falla

- **Sigues viendo rótulos apilados:** detén la prueba y verifica que abriste el archivo 0.7. Si ocurre otra vez, envíame una captura desde el mismo lugar.
- **El HUD dice `Luz en mano: No`:** la ruta debe mandarte a recoger en el oeste; no debería aparecer el prompt de entrega.
- **El contador marca 1 / 3:** ya se encendió una baliza. Sigue la ruta del HUD para recoger la siguiente esfera.
- **Studio muestra un error:** abre **Vista → Salida** (**View → Output**) y comparte el primer mensaje rojo completo.

Aún no he ejecutado esta versión dentro de Roblox Studio. El diseño general está en [Islas Cambiantes — Diseño, arquitectura e ingeniería](ISLAS_CAMBIANTES_ROBLOX.md).

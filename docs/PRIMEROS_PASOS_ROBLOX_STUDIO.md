# Primera sesión en Roblox Studio — Islas Cambiantes

No necesitas saber programar. El ZIP contiene un Place listo para abrir; no tienes que copiar ni pegar código.

## Versión 0.8

La expedición tiene tres islas conectadas por puentes: el **centro** es el punto de aparición, las **luces** están al oeste y las **balizas** al este. Sigue la ruta del HUD: sin luz, ve al oeste; con luz, vuelve al centro y cruza hacia el este. Enciende tres balizas para abrir la salida dorada.

Se eliminaron las `PointLight` del mapa y el HUD revisa la isla cada medio segundo, no en cada frame. Esto busca aliviar el rendimiento, pero todavía no se ha medido en Roblox Studio. Los rótulos 3D se limitan a los objetivos cercanos.

## Abrirlo en Windows

1. Descarga el ZIP y elige **Extraer todo** en el Explorador. No abras el Place desde dentro del ZIP.
2. Abre Roblox Studio.
3. Elige **Archivo → Abrir desde archivo…** (en inglés, **File → Open from File…**).
4. Abre `IslasCambiantes_Prueba_0.8.rbxlx` desde la carpeta extraída. Comprueba el **0.8** del nombre.
5. Pulsa **Play** y sigue el texto del HUD, los letreros cercanos y los puentes. Para interactuar, usa **E**.
6. Al terminar, pulsa **Stop**.

No publiques la experiencia ni cambies la configuración de Roblox para esta prueba.

## Si algo falla

- **El rendimiento sigue bajo:** detén la prueba; anota si ocurre al cargar o al caminar y, si puedes, el FPS que muestra Studio.
- **El bug sigue:** envíame una captura de la versión 0.8 donde se vea el HUD y el lugar exacto. No hace falta copiar código.
- **Studio muestra un error:** abre **Vista → Salida** (**View → Output**) y comparte el primer mensaje rojo completo.

Aún no he ejecutado ni medido esta versión dentro de Roblox Studio. El diseño general está en [Islas Cambiantes — Diseño, arquitectura e ingeniería](ISLAS_CAMBIANTES_ROBLOX.md).

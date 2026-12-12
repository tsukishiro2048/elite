# Primera sesión en Roblox Studio — Islas Cambiantes

No necesitas saber programar. El ZIP contiene un Place listo para abrir; no tienes que copiar ni pegar código.

## Versión 0.6: cómo orientarte

La expedición tiene tres islas conectadas por puentes de madera:

- **Centro:** donde apareces al iniciar la expedición.
- **Oeste:** isla de luces; recoge aquí las esferas brillantes.
- **Este:** santuario; entrega cada esfera en una baliza apagada.

La barra de rumbo del HUD y los letreros de los puentes te indican qué camino seguir. Si el HUD dice **Luz en mano: No**, ve al oeste a recoger una esfera. Si estás en el santuario del este sin luz, vuelve por el puente al centro y desde allí cruza el puente oeste. Cuando lleves una luz, regresa al centro y cruza el puente este para entregarla. Repite hasta encender las tres balizas.

**Una interacción no disponible ya no debería mostrar el botón de entrega:** el aviso `E · Entregar luz` aparece solo si tú llevas una esfera. El servidor vuelve a comprobar el estado antes de aceptar una acción.

El contador indica cuántas balizas ya encendiste; por ejemplo, **1 / 3** significa que una entrega se completó y todavía quedan dos. La salida dorada se habilita al encender las tres. La prueba permite entre una y cuatro personas; las semillas son temporales y no se guardan al cerrar Studio.

## Abrirlo en Windows

1. Descarga el ZIP y elige **Extraer todo** en el Explorador de archivos. No abras el Place desde dentro del ZIP.
2. Abre Roblox Studio.
3. Elige **Archivo → Abrir desde archivo…** (en inglés, **File → Open from File…**).
4. Abre `IslasCambiantes_Prueba_0.6.rbxlx` desde la carpeta extraída. Comprueba el **0.6** del nombre.
5. Pulsa **Play**. Sigue el rumbo del HUD, los letreros y los puentes; la tecla de interacción es **E**.
6. Al terminar, pulsa **Stop**.

No publiques la experiencia ni cambies la configuración de Roblox para esta prueba.

## Si algo falla

- **Ves `E · Entregar luz` cuando el HUD dice `Luz en mano: No`:** detén la prueba y confirma que abriste `IslasCambiantes_Prueba_0.6.rbxlx`, no el archivo 0.5. En la versión nueva el cliente oculta ese prompt cuando no llevas una luz. Si ocurre otra vez, envíame una captura.
- **El contador marca 1 / 3 y no llevas una luz:** ya encendiste una baliza; sigue el rumbo oeste para recoger la siguiente esfera.
- **Estás en el santuario y no sabes cómo volver:** sigue el letrero hacia el centro; cruza ese puente y toma el puente oeste.
- **Studio muestra un error:** abre **Vista → Salida** (**View → Output**) y comparte el primer mensaje rojo completo.

No he ejecutado esta versión dentro de Roblox Studio; el ZIP necesita esa prueba real. El diseño general está en [Islas Cambiantes — Diseño, arquitectura e ingeniería](ISLAS_CAMBIANTES_ROBLOX.md).

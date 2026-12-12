# Primera sesión en Roblox Studio — Islas Cambiantes

No necesitas saber programar. El ZIP contiene un Place listo para abrir; no tienes que copiar ni pegar código.

## Versión 0.9

La expedición tiene tres islas: **centro** (inicio), **oeste** (recoger esferas) y **este** (entregar en balizas). Sigue el rumbo del HUD: sin luz, ve al oeste; con luz, cruza al este. Enciende tres balizas para abrir la salida dorada.

Los prompts ahora se habilitan desde el servidor, no cambiando su distancia local en cada cliente. En una partida en solitario, la baliza no debe mostrar una acción de entrega cuando no llevas luz; el servidor también valida el estado al pulsar **E**. El contador **1 / 3** significa una baliza encendida y dos pendientes.

La escena del Place contiene 75 instancias y ninguna `PointLight`; el HUD actualiza el rumbo dos veces por segundo. Aun así, no se ha medido el rendimiento real en Studio.

## Abrirlo en Windows

1. Descarga el ZIP y elige **Extraer todo**. No abras el Place desde dentro del ZIP.
2. Abre Roblox Studio y elige **Archivo → Abrir desde archivo…** (en inglés, **File → Open from File…**).
3. Abre `IslasCambiantes_Prueba_0.9.rbxlx` desde la carpeta extraída. Comprueba el **0.9** del nombre.
4. Pulsa **Play**. Sigue el HUD, los letreros cercanos y los puentes. Interactúa con **E**.
5. Al terminar, pulsa **Stop**.

No publiques la experiencia.

## Si algo falla

- **No puedes recoger o entregar:** comprueba si aparece el prompt E cerca del objeto. Si aparece pero al pulsarlo no cambia el HUD/contador, abre **Vista → Salida** (**View → Output**) y envíame el primer error rojo; si no aparece, envíame una captura del lugar y del HUD.
- **Studio va lento antes de Play:** en ese momento los scripts del juego no están ejecutándose. Dime si ocurre al abrir el archivo o al acercar la cámara a alguna zona.
- **Studio va lento solo durante Play:** indícalo; todavía falta medir FPS allí.

No he ejecutado esta versión dentro de Roblox Studio. El diseño general está en [Islas Cambiantes — Diseño, arquitectura e ingeniería](ISLAS_CAMBIANTES_ROBLOX.md).

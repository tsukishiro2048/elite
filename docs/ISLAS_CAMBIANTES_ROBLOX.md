# Islas Cambiantes — Diseño, arquitectura e ingeniería para Roblox

**Estado:** vertical slice local de estabilidad 1.1; mantiene la expedición en tres islas, prompts controlados en servidor y ahora muestra contadores separados de luces recogidas y balizas activadas. Conserva la reducción de instancias de v1.0. No se ha probado ni perfilado en Roblox Studio.

**Plataforma:** Roblox Experience, móvil primero; PC y gamepad compatibles.

**Formato:** aventura cooperativa para 1–4 personas, con expediciones cortas y un puerto persistente.

**Principio de diseño:** el motivo para volver es explorar, dominar una habilidad o compartir algo con otras personas; no perseguir derrotas, rachas, recompensas aleatorias pagadas ni ofertas con presión.

**Primera vez en Studio:** sigue la [guía para principiantes](PRIMEROS_PASOS_ROBLOX_STUDIO.md). El flujo acordado es entregar cada iteración en un ZIP que se abre localmente en Roblox Studio.

> La versión 1.1 es un Place local para comprobar el bucle principal; no se ha ejecutado ni perfilado dentro de Roblox Studio, no incluye persistencia o compras y no está publicada como experiencia de Roblox. El HUD diferencia el contador de luces recogidas del de balizas activadas para localizar dónde se detiene la interacción; esto mejora la observabilidad, no demuestra que la mecánica o el rendimiento estén corregidos. La arquitectura posterior descrita aquí sigue siendo propuesta.

---

## 1. Visión del producto

### Promesa

**Una expedición breve; un archipiélago que cambia gracias a lo que haces.**

El jugador llega a un puerto en el cielo, se une a una expedición de unos 8–10 minutos, resuelve un objetivo cooperativo y vuelve con materiales para transformar su espacio. El recorrido y el clima varían entre expediciones, pero el progreso y las recompensas son claros y previsibles.

### Pilares

1. **Cooperación sin obligación:** 1–4 jugadores. Las expediciones se pueden completar en solitario; el grupo ayuda, pero no hay roles imprescindibles.
2. **Sesiones con cierre natural:** cada expedición tiene briefing, misión, extracción y resumen. No hay cola automática.
3. **Descubrimiento, no azar pagado:** el mapa puede variar, pero las compras nunca dependen de una caja aleatoria ni de una probabilidad oculta.
4. **Expresión y creación:** el puerto compartido, las herramientas y los cosméticos permiten mostrar preferencias sin dar ventajas de juego.
5. **Control del jugador:** dificultad legible, accesibilidad, precio visible, posibilidad de parar y ausencia de penalización por salir.

### Público y tono

Aventura amable para grupos de amistades y familias. No hay combate contra otros jugadores, armas realistas ni chat de texto creado por usuarios en el MVP. El contenido se mantendrá apto para público general y se revisará con las herramientas de clasificación y políticas vigentes de Roblox antes de publicar.

---

## 2. Diseño del juego

### Bucle principal

1. **Puerto:** explorar el espacio, cambiar apariencia, mirar el tablero de expediciones o reunirse con amistades.
2. **Contrato:** elegir una misión, un nivel de desafío y hasta dos herramientas. La descripción muestra objetivo, duración aproximada y reglas.
3. **Expedición:** atravesar islas modulares, coordinarse y completar un objetivo. El paisaje cambia una vez durante la misión, pero el cambio se anuncia y no bloquea el progreso.
4. **Extracción:** volver al punto de salida. El grupo puede terminar antes si ya completó el objetivo.
5. **Resumen y progreso:** se muestra qué logró el equipo, qué cambió en el puerto y qué recompensa garantizada recibió cada participante. Desde aquí se vuelve al puerto o se inicia otra expedición de forma explícita.

**Duración de referencia:** 8–10 minutos de misión, sin contar la espera del grupo. Es una hipótesis para playtests, no una meta de tiempo conectado.

### Primer bioma: Islas de Bruma

Un conjunto de plataformas flotantes, puentes de raíz y ruinas de observación. La bruma altera las rutas; no daña ni expulsa al jugador. La geometría usa piezas grandes y siluetas legibles en pantallas pequeñas.

**MVP de contenido:**

- 1 bioma.
- 8–12 módulos de terreno hechos a mano y combinados por el servidor.
- 3 contratos con variaciones de ruta.
- 4 herramientas cooperativas.
- 1 puerto persistente por jugador y un jardín/área común de grupo.
- 12–20 cosméticos iniciales, obtenibles por progreso o compra directa; sin estadísticas.

### Contratos del MVP

| Contrato | Objetivo | Cooperación | Resultado parcial |
|---|---|---|---|
| **Reavivar los faros** | Transportar luz a tres balizas y activar la salida | Una persona puede llevar luz mientras otra abre rutas | Cada baliza activada aporta progreso y una recompensa proporcional, sin perder lo ya logrado |
| **Guiar a las luciérnagas** | Encontrar criaturas luminosas y guiarlas a un refugio | El equipo puede despejar caminos o señalar direcciones | Las criaturas rescatadas cuentan aunque el grupo extraiga antes |
| **Sembrar el sendero** | Plantar semillas en puntos señalados para crear puentes temporales | El equipo decide qué ruta abrir primero | Cada semilla válida queda registrada como avance |

Las misiones usan objetivos y ubicaciones distintos, pero no resultados de azar con valor monetario. La variación de mapa sirve para descubrimiento, no para hacer que una compra parezca necesaria.

### Herramientas

Cada jugador lleva dos herramientas por expedición. Todas son útiles en solitario y tienen soluciones alternativas para no bloquear a un grupo por su composición.

- **Brújula de Brisa:** indica corrientes seguras y puede marcar un punto para el grupo.
- **Farol Resonante:** revela símbolos y caminos ocultos a corta distancia.
- **Semillero:** planta una plataforma temporal en lugares señalados.
- **Cuerda de Nube:** facilita cruzar huecos y rescatar a alguien que cayó.

Las herramientas no se compran con Robux ni mejoran daño, velocidad competitiva o probabilidad de recompensa. Se desbloquean jugando y se balancean como opciones, no como jerarquías de poder.

### Dificultad y fallos

- **Tranquila:** más tiempo, menos interacciones necesarias y pistas visuales reforzadas.
- **Exploradora:** configuración de referencia.
- **Desafío:** rutas alternativas y coordinación adicional; no reduce la recompensa de quien elige una dificultad menor.

Una caída devuelve al último punto seguro. Salir o desconectarse no borra progreso ya registrado. Si el grupo no termina el contrato, recibe el avance parcial garantizado. No hay “vidas” que se puedan comprar ni pago para reintentar.

**Modo individual:** reduce la cantidad de objetivos simultáneos y permite más tiempo. Un personaje guía puede ofrecer una pista, pero no juega por la persona ni convierte la misión en un tutorial permanente.

### Progresión

- **Semillas:** una sola moneda blanda, ganada jugando; se usa para decoraciones y cosméticos. No se vende por Robux.
- **Cuaderno de rutas:** registra biomas, criaturas y contratos completados. No tiene racha diaria ni reinicio de temporada.
- **Puerto:** cada jugador coloca una selección limitada de objetos decorativos en una cuadrícula; se guarda por `prefabId` y coordenadas, nunca como código libre.
- **Cosméticos:** atuendos compatibles con avatares de Roblox, mochilas, faroles, estelas suaves y emotes. No alteran colisiones ni hitboxes.

### Contenido de comunidad

**No incluir un editor abierto en el lanzamiento.** Primero se publican retos oficiales y variantes construidas con módulos autorizados. En una fase posterior se puede probar un editor por bloques con:

- piezas y reglas permitidas por el juego;
- vista previa privada y publicación por invitación o revisión;
- sin scripts del jugador, imágenes subidas ni textos públicos libres en el MVP;
- herramientas de denuncia, bloqueo y retirada de contenido;
- controles de edad y moderación conforme a las políticas de Roblox.

---

## 3. Dirección de arte, sonido y UX

### Arte

- **Estilo:** 3D estilizado, formas redondeadas y lectura clara; evitar ruido visual y materiales realistas pesados.
- **Paleta de referencia:** azul profundo para el cielo, turquesa para energía/agua, dorado cálido para objetivos activos, coral para avisos y crema para superficies transitables.
- **Lenguaje visual:** los objetivos se distinguen por forma e icono, no solo por color. Las rutas peligrosas se anuncian con animación y señalización antes de cambiar.
- **Avatares:** respetar la apariencia de Roblox; las herramientas se fijan en puntos visuales sin modificar tamaño ni colisión del avatar.
- **VFX:** partículas moderadas, sin destellos rápidos obligatorios; opción de reducir movimiento y brillo.

### Audio

- Capas ambientales tranquilas por bioma; variaciones musicales al completar un objetivo, no sonidos de casino.
- Sonido espacial suave para indicar balizas, semillas o criaturas.
- Subtítulos o indicaciones visuales para pistas importantes; ninguna mecánica depende exclusivamente del oído.
- El resumen final usa tonos de celebración moderados. Sin alarma de cuenta regresiva para compras o para obligar a otra partida.

### UI y navegación

**Puerto:**
- tablero de contratos;
- mesa de herramientas;
- jardín/espacio personal;
- tienda accesible cuando el jugador la abre, nunca como ventana emergente tras perder.

**Durante la expedición:**
- objetivo actual e icono de progreso;
- botones táctiles grandes para interactuar, usar herramienta y marcar ruta;
- indicador de fase del clima sin cuenta regresiva punitiva;
- opción de salir/volver al puerto desde el menú, con confirmación si hay progreso sin guardar.

**Al terminar:**
- resumen de objetivos completados, contribución del grupo y cambios del puerto;
- botones con igual claridad para **Volver al puerto** y **Otra expedición**;
- nada de iniciar una cola por defecto.

### Accesibilidad y localización

- controles táctiles con áreas amplias; teclado/ratón y gamepad probados;
- texto escalable, contraste suficiente, iconos redundantes y configuración de movimiento reducido;
- configuración de cámara y volumen independiente para música/efectos;
- textos en tabla de localización desde el primer día: español inicial, inglés después; evitar frases concatenadas dentro de scripts.

---

## 4. Arquitectura Roblox recomendada

### Estructura de la Experience

**Prototipo:** un solo Place con hub y zona de misión para validar el bucle sin depender de teletransportes.  
**MVP publicado:** separar en dos Places dentro de la misma Experience si los playtests confirman el formato:

1. **Puerto (público):** reuniones y formación de grupos; servidores de hasta 16 jugadores.
2. **Expedición (reservado):** una misión privada por grupo, 1–4 jugadores, creada por el servidor del puerto.

El servidor del puerto usa `TeleportService` para crear/usar un servidor reservado y mover al grupo. La misión guarda resultados antes de regresar al puerto. Los errores de teletransporte muestran reintento; nunca deben borrar recompensas ya concedidas.

**MVP social:** grupos de hasta cuatro formados en el mismo servidor del puerto. Invitaciones entre servidores, cola global y rellenar grupos a mitad de misión se posponen para no añadir complejidad ni presión.

### Diagrama lógico

```text
Cliente Roblox
  ├─ controles, cámara, HUD, efectos locales
  └─ RemoteEvents: solicitudes de intención
          ↓
Servidor Roblox — autoridad del juego
  ├─ RemoteGateway: tipos, permisos, distancia, fase y límites de frecuencia
  ├─ PartyService / MissionService / ObjectiveService
  ├─ RewardService / EconomyService / PurchaseService
  └─ ProfileService → DataStoreService
          ↓
Replicación de estados permitidos a los clientes
```

### Autoridad cliente/servidor

El **servidor es la fuente de verdad** para:

- pertenencia al grupo, contrato y dificultad;
- inicio/fase/fin de misión y estado de objetivos;
- interacciones válidas, recompensas, semillas y objetos poseídos;
- compras confirmadas y objetos concedidos;
- posición válida para interacciones y cooldowns.

El **cliente** se ocupa de entrada, cámara, UI, sonidos y efectos no críticos. Puede pedir “intentar interactuar con la baliza”, pero nunca enviar “la misión ya está ganada” o “añádeme 500 semillas”. Todo dato recibido se vuelve a validar en servidor.

### Máquina de estados de misión

```text
Hub → PartyReady → Briefing → Active → Extraction → Debrief → Hub
```

- `PartyReady`: grupo de 1–4; el líder elige contrato/dificultad.
- `Briefing`: muestra objetivo, herramientas y cómo salir.
- `Active`: servidor crea el mapa desde una semilla generada por él y actualiza objetivos.
- `Extraction`: se registra progreso final y se desactivan nuevas interacciones.
- `Debrief`: se calculan recompensas una vez, se guardan y se muestran.
- `Hub`: retorno explícito; no hay auto-requeue.

Las transiciones las ejecuta `MissionService`; los clientes reciben snapshots, nunca fijan el estado.

---

## 5. Organización en Roblox Studio

La estructura se puede crear desde Explorer en Studio. Rojo es opcional para control de versiones; no es requisito para el MVP.

```text
Workspace
├─ Hub
│  ├─ Spawn
│  ├─ ContractBoard
│  ├─ ToolTable
│  └─ PlayerHarborSlots
└─ MissionRuntime             (contenido generado por servidor)

ReplicatedStorage
├─ Remotes
│  ├─ PartyRequest            (RemoteEvent)
│  ├─ MissionRequest          (RemoteEvent)
│  ├─ InteractRequest         (RemoteEvent)
│  ├─ CosmeticRequest         (RemoteEvent)
│  ├─ PartySnapshot           (RemoteEvent)
│  ├─ MissionSnapshot         (RemoteEvent)
│  └─ UIMessage               (RemoteEvent)
└─ Shared
   ├─ Types
   ├─ GameConfig
   ├─ MissionCatalog           (datos que el cliente puede conocer)
   ├─ CosmeticCatalogPublic
   └─ Localization

ServerScriptService
├─ Bootstrap.server.lua
├─ RemoteGateway.lua
└─ Services
   ├─ PartyService.lua
   ├─ MissionService.lua
   ├─ ObjectiveService.lua
   ├─ ProfileService.lua
   ├─ RewardService.lua
   ├─ EconomyService.lua
   ├─ PurchaseService.lua
   └─ SafetyService.lua

ServerStorage
├─ MissionChunks
├─ ObjectivePrefabs
├─ CosmeticAssets
└─ ServerConfig               (datos privados del servidor)

StarterPlayer
└─ StarterPlayerScripts
   ├─ ClientBootstrap.client.lua
   └─ Controllers
      ├─ InputController.lua
      ├─ HUDController.lua
      ├─ PartyController.lua
      ├─ MissionController.lua
      └─ AudioController.lua

StarterGui
├─ HubGui
├─ MissionGui
├─ DebriefGui
└─ SettingsGui
```

### Convenciones de contenido

- `CollectionService` tags para `Objective`, `Interactable`, `Checkpoint` y `MissionChunk`.
- Attributes para `ObjectiveId`, `ChunkId` y configuración no secreta; el servidor mantiene su registro autoritativo.
- Nombres legibles y estables: `MSN_Beacon_01`, `CHUNK_CloudBridge_A`, `SFX_Objective_Complete`.
- Configuración separada de lógica. Los catálogos compartidos no contienen secretos, tokens ni información privada.
- `StreamingEnabled` y pruebas de carga se habilitan para la zona de misión; los puntos de interés importantes reciben prioridad de streaming cuando corresponde.

---

## 6. Servicios y responsabilidades

| Servicio | Responsabilidad | No debe hacer |
|---|---|---|
| `PartyService` | Crear grupo, aceptar/rechazar invitación local, dejar grupo y comprobar líder | Conceder recompensas |
| `MissionService` | Máquina de estados, semilla de mapa, tiempos y finalización | Confiar en el reloj o estado enviado por el cliente |
| `ObjectiveService` | Registrar objetivos y validar interacciones | Aceptar IDs desconocidos o interacción a distancia |
| `ProfileService` | Cargar, migrar y guardar perfil | Guardar en cada movimiento o guardar datos personales innecesarios |
| `RewardService` | Calcular recompensa garantizada desde objetivos registrados por servidor | Leer montos enviados por el cliente |
| `EconomyService` | Saldo de semillas y desbloqueos de juego | Vender moneda que oculte el precio real |
| `PurchaseService` | Consultar catálogo, procesar recibos y conceder productos aprobados | Confiar en una señal local de compra exitosa |
| `RemoteGateway` | Validación de tipos, permisos, estado, distancia y frecuencia | Ejecutar lógica de misión sin validación |
| Controladores cliente | UI, cámara, controles, VFX y audio | Escribir perfil, saldo o resultado de misión |

### Contratos de red

**Cliente → servidor:**

- `PartyRequest(action, targetUserId?)`: acciones permitidas de grupo; el servidor comprueba que ambos estén en el mismo servidor y que la acción sea válida.
- `MissionRequest(contractId, difficultyId)`: el servidor comprueba líder, tamaño de grupo y catálogo.
- `InteractRequest(objectiveId, actionId)`: el servidor comprueba fase, distancia, existencia, cooldown y permisos.
- `CosmeticRequest(cosmeticId, slot)`: solo equipar objetos que el perfil ya posee.

**Servidor → cliente:**

- `PartySnapshot`: grupo y estado visible.
- `MissionSnapshot`: fase, objetivos, puntos seguros y resultado permitido.
- `UIMessage`: errores comprensibles, instrucciones y resumen.

No crear remotes `GrantCurrency`, `MissionWon`, `SetPosition` o `SetInventory`. Se aplican límites de frecuencia por jugador y por acción; una interacción tiene además cooldown e idempotencia en servidor. Evitar `RemoteFunction` para operaciones que puedan esperar en DataStore o teleport.

---

## 7. Datos, persistencia y compras

### Perfil persistente mínimo

```lua
{
    schemaVersion = 1,
    seeds = 0,
    ownedCosmetics = {},
    equippedCosmetics = {},
    harbor = {
        level = 1,
        decorations = {} -- { prefabId, gridX, gridZ, rotation }
    },
    discoveries = {},
    settings = {
        musicVolume = 0.7,
        effectsVolume = 0.8,
        reducedMotion = false
    }
}
```

- Clave de DataStore basada en `UserId`; no guardar nombre real, mensajes privados ni perfiles psicológicos.
- Usar `UpdateAsync` para cambios de saldo/inventario y migraciones versionadas. No hacer lectura-modificación-escritura con `SetAsync` como si fuera transacción.
- Autoguardado espaciado y al finalizar hitos; `PlayerRemoving` y `BindToClose` como mejores esfuerzos, no como único mecanismo.
- Reintentos con backoff y límites; si los datos no cargan, bloquear compras y mostrar modo seguro en vez de crear un perfil vacío que pueda sobrescribir el existente.
- Recompensa con `missionId` único e idempotencia: si el mismo resultado llega dos veces, no duplicar semillas.
- Limitar el tamaño del historial: guardar descubrimientos resumidos, no todas las sesiones indefinidamente.

### Economía

- `Seeds`: moneda de juego ganada en contratos; no comprable con Robux y sin conversión a dinero real.
- Compras con Robux: objetos cosméticos o acceso a una expansión, con precio y contenido visibles antes de abrir el prompt de Roblox.
- Preferir objetos permanentes y compra directa. No incluir loot boxes, tiradas, “pity”, pases que caducan o moneda premium intermediaria.
- Para productos de desarrollador, conceder el artículo únicamente desde el procesamiento de recibos del servidor y de forma idempotente. Para pases permanentes, comprobar la propiedad en servidor. No conceder por un mensaje del cliente.
- Si hay audiencia menor, añadir controles familiares y configuración de compra prudente; el juego no debe pedir a un niño que convenza a una persona adulta para comprar.

---

## 8. Generación del mapa y rendimiento

### Generación controlada

1. El servidor crea una semilla de misión.
2. Selecciona módulos validados de una lista blanca para el bioma y contrato.
3. Comprueba que haya una ruta válida entre inicio, objetivos y extracción.
4. Coloca objetivos usando puntos de anclaje marcados.
5. Replica a clientes la misión visible; la validez de objetivos sigue siendo del servidor.

No usar generación arbitraria de piezas sin límites. Cada módulo tiene puntos de entrada/salida, coste de memoria y reglas de compatibilidad. Mantener siempre al menos una ruta accesible y un método de recuperación si alguien cae.

### Objetivos iniciales de ingeniería

Metas provisionales a confirmar en dispositivos reales:

- controles legibles en móvil, PC y gamepad;
- objetivo de 30 FPS en móvil de gama media durante la misión;
- llegada al puerto y carga de misión sin bloqueos prolongados en conexiones comunes;
- cero duplicación de recompensas en reintentos, desconexiones o doble envío de eventos;
- no más de cuatro participantes activos por servidor de expedición.

Reducir partes pequeñas y efectos simultáneos; reutilizar prefabs; evitar física replicada innecesaria y loops por frame en servidor. Medir con Developer Console y MicroProfiler; usar Device Emulator para primera pasada y dispositivos físicos para aceptación.

---

## 9. Seguridad, privacidad y bienestar

- Validar cada acción de cliente en servidor: tipo, rango, propiedad, estado de misión, distancia y frecuencia.
- No aceptar semillas de mapa, precio, saldo, recompensa o IDs de producto propuestos por un cliente.
- No usar compras, derrotas, duración de sesión ni nivel de gasto para dirigir ofertas personalizadas.
- No registrar mensajes de usuarios para analítica. Para el MVP, los retos públicos se construyen con plantillas y no con texto libre.
- Si se añade texto creado por jugadores, filtrar con las herramientas oficiales de Roblox y ofrecer denuncia/bloqueo; no intentar reemplazar moderación de plataforma.
- Permitir dejar una misión sin castigo. Guardar progreso válido y devolver a un punto seguro cuando sea posible.
- No perseguir duración media como KPI. Medir retorno voluntario y diversión junto con preguntas opcionales de control del tiempo.
- Vigilar concentración del gasto y quejas/reembolsos de forma agregada; no usar esa información para identificar y presionar a quienes más gastan.

---

## 10. Pruebas y criterios de aceptación

### Pruebas funcionales

- 1 jugador y grupo de 2 y 4; todas las misiones completables con cualquier combinación de herramientas.
- Cambiar de dificultad altera objetivos de forma declarada y no borra progreso.
- Salir, desconectarse, reconectar, volver a puerto y fallar un teleport no duplica ni elimina recompensas válidas.
- Guardar/cargar perfil, migrar versión y recuperarse de un fallo temporal de DataStore.
- Un jugador no puede equipar cosméticos no poseídos ni cambiar objetivos mediante exploits de cliente.

### Pruebas de red y abuso

- Repetición de `InteractRequest`, IDs inexistentes, distancia inválida, datos mal tipados y spam.
- Cliente que reporta falsamente victoria, semillas, moneda o compra.
- Salida del líder, salida de uno de los miembros y servidores cerrándose durante el resumen.
- Teleports en una Experience publicada de prueba; no confiar solo en Play Solo para esta etapa.

### Playtest de diseño

Primera ronda cualitativa con grupos pequeños: ¿entienden el objetivo?, ¿se coordinan sin instrucciones largas?, ¿pueden terminar o salir cuando quieren?, ¿la recompensa se entiende? Después, beta cerrada para observar D1/D7/D30, invitaciones, finalización de misiones, uso del puerto, compartir retos y compras opcionales.

**Métricas de protección:** control percibido, sesiones más largas de lo planeado, compras repetidas en poco tiempo, reembolsos y concentración del gasto. Si una mejora de retorno eleva estas señales de daño, se rediseña la mecánica; no se celebra como éxito.

---

## 11. Plan de construcción

### Fase 0 — Graybox

- Experience privada y escena del puerto con bloques simples.
- Una ruta de misión, un objetivo y extracción.
- Controles táctiles, teclado y gamepad básicos.
- Prueba con 1 y 4 clientes desde Studio.

### Fase 1 — Vertical slice

- Un contrato completo de 8–10 minutos.
- Dos herramientas, un cambio ambiental y resumen final.
- Validación server-authoritative de objetivos y recompensa.
- Sin tienda hasta demostrar que el bucle principal es divertido.

### Fase 2 — MVP

- Tres contratos, cuatro herramientas, modo individual escalado.
- Puerto persistente y cosméticos directos.
- Persistencia robusta, controles, accesibilidad, teleports si se usa el segundo Place.
- Prueba de seguridad y rendimiento en móviles físicos.

### Fase 3 — Beta

- Añadir variantes de módulos y más decoración.
- Validar retorno voluntario y bienestar, además de economía.
- Corregir contenido y UX antes de abrir creación comunitaria.

### Fase 4 — Comunidad

- Retos por plantillas, primero privados y luego revisados.
- Nuevos biomas permanentes y paquetes de expansión.
- Cola entre servidores solo si hay demanda suficiente y se puede probar de forma segura.

---

## 12. Decisiones que quedan fijadas para el MVP

- Nombre de trabajo: **Islas Cambiantes**.
- Roblox Experience familiar, cooperativa, móvil primero.
- 1–4 jugadores; 1 jugador siempre viable.
- Expediciones de referencia de 8–10 minutos con salida clara.
- Un bioma y tres contratos en el MVP.
- Servidor autoritativo; el cliente no concede progreso ni moneda.
- Un solo tipo de moneda ganada jugando; Robux solo para compras directas opcionales.
- Sin loot boxes, rachas obligatorias, FOMO, pay-to-win, pase caducable ni matchmaking que manipule resultados.
- Sin editor abierto ni chat libre creado por jugadores en el lanzamiento.
- Prototipo primero en un Place; separar Puerto y Expedición en Places distintos cuando el bucle y el grupo estén probados.

**Base implementada en la vertical slice 0.9:** se conservan las tres islas separadas, no hay `PointLight`, el HUD consulta la zona cada 0,5 s y el servidor habilita/valida los `ProximityPrompt`. En solitario, la baliza no ofrece entrega con las manos vacías. La distancia mínima entre esferas y balizas es 194,2 studs.

**Cambio diagnóstico de la vertical slice 1.0:** los scripts ya no crean 13 `BillboardGui` flotantes (cada uno con texto y borde), ni `Highlight` temporales al recoger/entregar. También se quitan cuatro estructuras físicas de orientación y sus ocho soportes: son 12 piezas físicas menos. Los caminos se distinguen por color y el HUD conserva la guía de rumbo. Se reduce trabajo de inicialización y replicación en el servidor como hipótesis medible; no se afirma que esto mejore FPS o resuelva el lag. La reducción no identifica si el problema viene del editor, de la carga del Place, de Play o de otro componente.

**Cambio de estabilidad de la vertical slice 1.1:** el HUD muestra `Luces: n/3 · Balizas: n/3` leyendo `LightsCollected`, `LightsTotal`, `BeaconsLit` y `BeaconsTotal`, atributos que el servidor ya publica. El objetivo es distinguir una recogida registrada de una entrega registrada durante la prueba, sin crear nuevos objetos de UI ni cambiar las reglas de la misión.

**Verificación pendiente:** el XML, configuración de prompts y archivos del ZIP se pueden validar estáticamente; todavía hace falta medir rendimiento y probar el flujo en Roblox Studio. La captura y los contadores permitirán saber si no aparece el prompt, si la recogida no se registra, o si falla la entrega. También hay que distinguir lag antes de Play, tirón al entrar en Play y lag sostenido.

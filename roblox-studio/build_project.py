"""Generate the Rojo/Roda project tree for Islas Cambiantes v0.7."""

import json
from pathlib import Path

ROOT = Path(__file__).resolve().parent


def node(class_name, properties=None, children=None):
    result = {"$className": class_name}
    if properties:
        result["$properties"] = properties
    if children:
        result.update(children)
    return result


def part(name, size, position, color, material="SmoothPlastic", extra=None, children=None):
    props = {
        "Anchored": True,
        "CanCollide": True,
        "Material": material,
        "Color": color,
        "Position": position,
        "Size": size,
        "TopSurface": "Smooth",
        "BottomSurface": "Smooth",
    }
    if extra:
        props.update(extra)
    return node("Part", props, children)


def prompt(action, object_text, enabled=False, hold=0.2, distance=12):
    return node(
        "ProximityPrompt",
        {
            "ActionText": action,
            "ObjectText": object_text,
            "KeyboardKeyCode": "E",
            "GamepadKeyCode": "ButtonX",
            "HoldDuration": hold,
            "MaxActivationDistance": distance,
            "RequiresLineOfSight": False,
            "Enabled": enabled,
        },
    )


def point_light(color, brightness=0.5, reach=16):
    return node(
        "PointLight",
        {
            "Color": color,
            "Brightness": brightness,
            "Range": reach,
            "Shadows": False,
        },
    )


def add_signpost(children, name, x, z, color):
    """Add a low, non-blocking signboard and its two supports."""
    children[name] = part(
        name,
        [8, 2.8, 0.5],
        [x, 5, z],
        color,
        "WoodPlanks",
        extra={"CanCollide": False, "CanTouch": False},
        children={"PointLight": point_light(color, 0.6, 12)},
    )
    for suffix, offset in (("PosteA", -3), ("PosteB", 3)):
        post_name = f"{name}_{suffix}"
        children[post_name] = part(
            post_name,
            [0.5, 2.4, 0.5],
            [x + offset, 3.2, z],
            [0.42, 0.31, 0.2],
            "WoodPlanks",
            extra={"CanCollide": False, "CanTouch": False},
        )


def build_world():
    port_children = {
        "IslaPuerto": part(
            "IslaPuerto", [72, 4, 72], [-320, 0, 0], [0.36, 0.52, 0.48], "Grass"
        ),
        "PasarelaPuerto": part(
            "PasarelaPuerto",
            [10, 0.28, 38],
            [-320, 2.14, 2],
            [0.51, 0.39, 0.26],
            "WoodPlanks",
        ),
        "SpawnPuerto": node(
            "SpawnLocation",
            {
                "Anchored": True,
                "Neutral": True,
                "Duration": 0,
                "Material": "Neon",
                "Color": [0.36, 0.79, 0.76],
                "Position": [-320, 2.6, 25],
                "Size": [8, 1, 8],
            },
        ),
        "TablonContratos": part(
            "TablonContratos",
            [5, 8, 2],
            [-320, 6, -17],
            [0.57, 0.43, 0.28],
            "WoodPlanks",
            children={
                "PointLight": point_light([0.55, 0.88, 0.9], 0.45, 14),
                "ProximityPrompt": prompt("Iniciar", "Reavivar los faros", True, 0.35, 12),
            },
        ),
        "FaroDelPuerto": part(
            "FaroDelPuerto",
            [3, 10, 3],
            [-347, 7, 0],
            [0.36, 0.57, 0.61],
            "Metal",
            children={
                "PointLight": point_light([0.39, 0.85, 0.92], 1.0, 24),
            },
        ),
        "BancoPuerto": part(
            "BancoPuerto",
            [10, 1, 2],
            [-302, 2.8, 20],
            [0.48, 0.37, 0.25],
            "WoodPlanks",
        ),
    }

    expedition_children = {
        "IslaInicio": part(
            "IslaInicio", [90, 4, 90], [0, 0, 0], [0.34, 0.5, 0.42], "Grass"
        ),
        "IslaFragmentos": part(
            "IslaFragmentos", [72, 4, 72], [-116, 0, 0], [0.36, 0.54, 0.49], "Grass"
        ),
        "SantuarioBalizas": part(
            "SantuarioBalizas", [72, 4, 72], [116, 0, 0], [0.34, 0.47, 0.52], "Slate"
        ),
        "CaminoInicio": part(
            "CaminoInicio", [8, 0.28, 52], [0, 2.14, 0], [0.52, 0.42, 0.3], "WoodPlanks"
        ),
        "PuenteHaciaLuces": part(
            "PuenteHaciaLuces", [48, 0.28, 8], [-62, 2.14, 0], [0.52, 0.42, 0.3], "WoodPlanks"
        ),
        "RielLucesNorte": part(
            "RielLucesNorte", [48, 2, 1], [-62, 3.1, -4.5], [0.4, 0.32, 0.24], "WoodPlanks"
        ),
        "RielLucesSur": part(
            "RielLucesSur", [48, 2, 1], [-62, 3.1, 4.5], [0.4, 0.32, 0.24], "WoodPlanks"
        ),
        "PuenteHaciaBalizas": part(
            "PuenteHaciaBalizas", [48, 0.28, 8], [62, 2.14, 0], [0.52, 0.42, 0.3], "WoodPlanks"
        ),
        "RielBalizasNorte": part(
            "RielBalizasNorte", [48, 2, 1], [62, 3.1, -4.5], [0.4, 0.32, 0.24], "WoodPlanks"
        ),
        "RielBalizasSur": part(
            "RielBalizasSur", [48, 2, 1], [62, 3.1, 4.5], [0.4, 0.32, 0.24], "WoodPlanks"
        ),
        "CaminoFragmentos": part(
            "CaminoFragmentos", [6, 0.28, 56], [-116, 2.14, 0], [0.52, 0.42, 0.3], "WoodPlanks"
        ),
        "CaminoFragmentoOeste": part(
            "CaminoFragmentoOeste", [30, 0.28, 5], [-131, 2.14, -20], [0.52, 0.42, 0.3], "WoodPlanks"
        ),
        "CaminoFragmentoEste": part(
            "CaminoFragmentoEste", [30, 0.28, 5], [-101, 2.14, 20], [0.52, 0.42, 0.3], "WoodPlanks"
        ),
        "CaminoBalizas": part(
            "CaminoBalizas", [6, 0.28, 56], [116, 2.14, 0], [0.52, 0.42, 0.3], "WoodPlanks"
        ),
        "CaminoBalizaOeste": part(
            "CaminoBalizaOeste", [30, 0.28, 5], [101, 2.14, -20], [0.52, 0.42, 0.3], "WoodPlanks"
        ),
        "CaminoBalizaEste": part(
            "CaminoBalizaEste", [30, 0.28, 5], [131, 2.14, 20], [0.52, 0.42, 0.3], "WoodPlanks"
        ),
        "PuntoDeAparicion": part(
            "PuntoDeAparicion", [2, 1, 2], [0, 3, 0], [0.36, 0.79, 0.76], "Neon",
            extra={
                "Transparency": 1,
                "CanCollide": False,
                "CanQuery": False,
                "Orientation": [0, 90, 0],
            },
        ),
        "PortalRetorno": part(
            "PortalRetorno", [6, 10, 3], [0, 7, 34], [0.25, 0.76, 0.78], "Neon",
            extra={"CanCollide": False},
            children={
                "PointLight": point_light([0.3, 0.9, 0.95], 0.8, 18),
                "ProximityPrompt": prompt("Volver", "Puerto de Bruma", False, 1.0, 12),
            },
        ),
        "Salida": part(
            "Salida", [6, 10, 3], [116, 7, -27], [1.0, 0.78, 0.4], "Neon",
            extra={"CanCollide": False},
            children={
                "PointLight": point_light([1.0, 0.72, 0.28], 0.35, 20),
                "ProximityPrompt": prompt("Extraer", "Salida de la expedición", False, 0.35, 12),
            },
        ),
        "PortalRetornoSalida": part(
            "PortalRetornoSalida", [6, 10, 3], [124, 7, -27], [0.25, 0.76, 0.78], "Neon",
            extra={"CanCollide": False},
            children={
                "PointLight": point_light([0.3, 0.9, 0.95], 0.6, 16),
                "ProximityPrompt": prompt("Volver", "Puerto de Bruma", False, 0.5, 12),
            },
        ),
    }

    # Nearby, non-blocking wayfinding signs support the HUD without crowding the view.
    add_signpost(expedition_children, "SenalLucesCentro", -36, 8, [0.2, 0.78, 0.76])
    add_signpost(expedition_children, "SenalSantuarioCentro", 36, 8, [1.0, 0.66, 0.28])
    add_signpost(expedition_children, "SenalCentroLuces", -85, 8, [0.2, 0.78, 0.76])
    add_signpost(expedition_children, "SenalCentroSantuario", 85, 8, [1.0, 0.66, 0.28])

    # Pickups live on the west island; delivery beacons live on the east island.
    # The strict threshold matches the documented minimum separation.
    fragment_positions = [(-137, 4.5, -20), (-116, 4.5, 0), (-95, 4.5, 20)]
    beacon_positions = [(95, 8, -20), (116, 8, 0), (137, 8, 20)]
    minimum_distance = min(
        ((fx - bx) ** 2 + (fz - bz) ** 2) ** 0.5
        for fx, _, fz in fragment_positions
        for bx, _, bz in beacon_positions
    )
    assert minimum_distance > 194, f"pickup/beacon islands too close: {minimum_distance:.1f} studs"
    print(f"Minimum pickup-to-beacon distance: {minimum_distance:.1f} studs")

    fragment_folder_children = {}
    beacon_folder_children = {}

    for index, (x, y, z) in enumerate(fragment_positions, start=1):
        expedition_children[f"PedestalLuz_{index}"] = part(
            f"PedestalLuz_{index}",
            [8, 1, 8],
            [x, 2.5, z],
            [0.36, 0.43, 0.43],
            "Slate",
        )
        fragment_folder_children[f"Fragmento_{index}"] = part(
            f"Fragmento_{index}",
            [3, 3, 3],
            [x, y, z],
            [1.0, 0.88, 0.56],
            "Neon",
            extra={"Shape": "Ball", "CanCollide": False, "CanTouch": False},
            children={
                "PointLight": point_light([1.0, 0.88, 0.56], 2.0, 22),
                "ProximityPrompt": prompt("Recoger", "Fragmento de luz", False, 0.25, 10),
            },
        )

    for index, (x, y, z) in enumerate(beacon_positions, start=1):
        expedition_children[f"PedestalBaliza_{index}"] = part(
            f"PedestalBaliza_{index}",
            [8, 0.9, 8],
            [x, 2.45, z],
            [0.36, 0.43, 0.43],
            "Slate",
        )
        beacon_folder_children[f"Baliza_{index}"] = part(
            f"Baliza_{index}",
            [6, 12, 6],
            [x, y, z],
            [0.12, 0.52, 0.68],
            "Metal",
            children={
                "PointLight": point_light([0.2, 0.85, 1.0], 1.1, 24),
                "ProximityPrompt": prompt("Entregar luz", f"Baliza {index}", False, 0.3, 10),
            },
        )

    expedition_children["Fragmentos"] = node("Folder", children=fragment_folder_children)
    expedition_children["Balizas"] = node("Folder", children=beacon_folder_children)

    return node(
        "Folder",
        children={
            "Puerto": node("Folder", children=port_children),
            "Expedicion": node("Folder", children=expedition_children),
        },
    )


project = {
    "name": "Islas Cambiantes - Vertical Slice 0.7",
    "tree": {
        "$className": "DataModel",
        "Workspace": {
            "$className": "Workspace",
            "$properties": {"Gravity": 196.2, "FallenPartsDestroyHeight": -100},
            "IslasCambiantesPrototype": build_world(),
        },
        "Lighting": {
            "$className": "Lighting",
            "$properties": {
                "Brightness": 2,
                "ClockTime": 14.5,
                "Ambient": [0.43, 0.52, 0.58],
                "OutdoorAmbient": [0.5, 0.58, 0.65],
            },
        },
        "ServerScriptService": {
            "$className": "ServerScriptService",
            "Main.server.lua": {"$path": "v0.7/Main.server.lua"},
            "Services": {
                "$className": "Folder",
                "MissionService": {"$path": "v0.7/Services/MissionService.lua"},
                "ObjectiveService": {"$path": "v0.7/Services/ObjectiveService.lua"},
            },
        },
        "StarterPlayer": {
            "$className": "StarterPlayer",
            "StarterPlayerScripts": {
                "$className": "StarterPlayerScripts",
                "HUD.client.lua": {"$path": "v0.7/HUD.client.lua"},
            },
        },
    },
}

(ROOT / "IslasCambiantes.project.json").write_text(
    json.dumps(project, ensure_ascii=False, indent=2) + "\n", encoding="utf-8"
)
print(f"Wrote {ROOT / 'IslasCambiantes.project.json'}")

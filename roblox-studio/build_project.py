"""Generate the Rojo/Roda project tree for Islas Cambiantes v0.4."""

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


def build_world():
    port_children = {
        "IslaPuerto": part(
            "IslaPuerto", [72, 4, 72], [-180, 0, 0], [0.36, 0.52, 0.48], "Grass"
        ),
        "PasarelaPuerto": part(
            "PasarelaPuerto",
            [10, 0.28, 38],
            [-180, 2.14, 2],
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
                "Position": [-180, 2.6, 25],
                "Size": [8, 1, 8],
            },
        ),
        "TablonContratos": part(
            "TablonContratos",
            [5, 8, 2],
            [-180, 6, -17],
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
            [-207, 7, 0],
            [0.36, 0.57, 0.61],
            "Metal",
            children={
                "PointLight": point_light([0.39, 0.85, 0.92], 1.0, 24),
            },
        ),
        "BancoPuerto": part(
            "BancoPuerto",
            [10, 1, 2],
            [-162, 2.8, 20],
            [0.48, 0.37, 0.25],
            "WoodPlanks",
        ),
    }

    expedition_children = {
        "IslaExpedicion": part(
            "IslaExpedicion", [160, 4, 160], [0, 0, 0], [0.34, 0.5, 0.42], "Grass"
        ),
        "CaminoPrincipal": part(
            "CaminoPrincipal",
            [8, 0.28, 132],
            [0, 2.14, 0],
            [0.52, 0.42, 0.3],
            "WoodPlanks",
        ),
        "CaminoLuzOeste": part(
            "CaminoLuzOeste",
            [58, 0.28, 5],
            [-27, 2.14, 40],
            [0.52, 0.42, 0.3],
            "WoodPlanks",
        ),
        "CaminoLuzEste": part(
            "CaminoLuzEste",
            [58, 0.28, 5],
            [27, 2.14, 10],
            [0.52, 0.42, 0.3],
            "WoodPlanks",
        ),
        "CaminoBalizaOeste": part(
            "CaminoBalizaOeste",
            [50, 0.28, 5],
            [-22, 2.14, -20],
            [0.52, 0.42, 0.3],
            "WoodPlanks",
        ),
        "CaminoBalizaEste": part(
            "CaminoBalizaEste",
            [48, 0.28, 5],
            [22, 2.14, -30],
            [0.52, 0.42, 0.3],
            "WoodPlanks",
        ),
        "PuntoDeAparicion": part(
            "PuntoDeAparicion",
            [2, 1, 2],
            [0, 3, 66],
            [0.36, 0.79, 0.76],
            "Neon",
            extra={"Transparency": 1, "CanCollide": False, "CanQuery": False},
        ),
        "PortalRetorno": part(
            "PortalRetorno",
            [6, 10, 3],
            [0, 7, 74],
            [0.25, 0.76, 0.78],
            "Neon",
            extra={"CanCollide": False},
            children={
                "PointLight": point_light([0.3, 0.9, 0.95], 0.8, 18),
                "ProximityPrompt": prompt("Volver", "Puerto de Bruma", False, 1.0, 12),
            },
        ),
        "Salida": part(
            "Salida",
            [6, 10, 3],
            [0, 7, -73],
            [1.0, 0.78, 0.4],
            "Neon",
            extra={"CanCollide": False},
            children={
                "PointLight": point_light([1.0, 0.72, 0.28], 0.35, 20),
                "ProximityPrompt": prompt("Extraer", "Salida de la expedición", False, 0.35, 12),
            },
        ),
        "PortalRetornoSalida": part(
            "PortalRetornoSalida",
            [6, 10, 3],
            [9, 7, -73],
            [0.25, 0.76, 0.78],
            "Neon",
            extra={"CanCollide": False},
            children={
                "PointLight": point_light([0.3, 0.9, 0.95], 0.6, 16),
                "ProximityPrompt": prompt("Volver", "Puerto de Bruma", False, 0.5, 12),
            },
        ),
    }

    # Keep every pickup clearly away from every delivery beacon. This is an
    # explicit regression guard for the reported "pick up and deliver here" feel.
    fragment_positions = [(-55, 4.1, 40), (55, 4.1, 10), (0, 4.1, -55)]
    beacon_positions = [(-45, 7, -20), (45, 7, -30), (0, 7, 5)]
    minimum_distance = min(
        ((fx - bx) ** 2 + (fz - bz) ** 2) ** 0.5
        for fx, _, fz in fragment_positions
        for bx, _, bz in beacon_positions
    )
    assert minimum_distance >= 35, f"pickup/beacon locations too close: {minimum_distance:.1f} studs"
    print(f"Minimum pickup-to-beacon distance: {minimum_distance:.1f} studs")

    fragment_folder_children = {}
    beacon_folder_children = {}

    for index, (x, y, z) in enumerate(fragment_positions, start=1):
        expedition_children[f"PedestalLuz_{index}"] = part(
            f"PedestalLuz_{index}",
            [6, 0.8, 6],
            [x, 2.4, z],
            [0.36, 0.43, 0.43],
            "Slate",
        )
        fragment_folder_children[f"Fragmento_{index}"] = part(
            f"Fragmento_{index}",
            [2.5, 2.5, 2.5],
            [x, y, z],
            [1.0, 0.88, 0.56],
            "Neon",
            extra={"Shape": "Ball", "CanCollide": False, "CanTouch": False},
            children={
                "PointLight": point_light([1.0, 0.88, 0.56], 1.2, 12),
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
            [4, 10, 4],
            [x, y, z],
            [0.37, 0.47, 0.54],
            "Metal",
            children={
                "PointLight": point_light([1.0, 0.82, 0.45], 0.35, 14),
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
    "name": "Islas Cambiantes - Vertical Slice 0.4",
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
            "Main.server.lua": {"$path": "v0.4/Main.server.lua"},
            "Services": {
                "$className": "Folder",
                "MissionService": {"$path": "v0.4/Services/MissionService.lua"},
                "ObjectiveService": {"$path": "v0.4/Services/ObjectiveService.lua"},
            },
        },
        "StarterPlayer": {
            "$className": "StarterPlayer",
            "StarterPlayerScripts": {
                "$className": "StarterPlayerScripts",
                "HUD.client.lua": {"$path": "v0.4/HUD.client.lua"},
            },
        },
    },
}

(ROOT / "IslasCambiantes.project.json").write_text(
    json.dumps(project, ensure_ascii=False, indent=2) + "\n", encoding="utf-8"
)
print(f"Wrote {ROOT / 'IslasCambiantes.project.json'}")

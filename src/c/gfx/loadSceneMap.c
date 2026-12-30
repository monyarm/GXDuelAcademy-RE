#include "global.h"
#include "game/scene.h"

/* draws only a scene's cells; nothing calls it */
void LoadSceneMap(u16 *map, u16 unused, u16 place, u16 palette, u16 tile, const u16 *scene) {
    SCENE_PARTS;
    SCENE_CELLS(32);
    u16 i;

    DRAW_SCENE_CELLS((void)0, tile, palette << 12)
}

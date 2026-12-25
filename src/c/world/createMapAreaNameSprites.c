#include "global.h"
#include "structs/Sprite.h"
#include "structs/MapAreaName.h"

void CreateMapAreaNameSprites(void) {
    u32 i;

    for (i = 0; i < 6; i++) {
        MapAreaName.sprites[i] = AllocateSprite(i * 4 + 0xFF40, 0, i * 4 + 960);
        SET_SPRITE_PRIORITY(MapAreaName.sprites[i], 0);
        SET_SPRITE_ORDER(MapAreaName.sprites[i], 0);
        HIDE_SPRITE(MapAreaName.sprites[i]);
        MapAreaName.sprites[i]->origin_x = 0;
        MapAreaName.sprites[i]->origin_y = 0;
        MapAreaName.sprites[i]->shape = SPRITE_SHAPE(32, 16);
        MapAreaName.sprites[i]->palette = 13;
    }
    MapAreaName.x = -192;
    MapAreaName.y = 0;
    MapAreaName.frames_left = 0;
    MapAreaName.step = 0;
    MapAreaName.area = 0xFFFF;
}

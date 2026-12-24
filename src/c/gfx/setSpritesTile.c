#include "global.h"
#include "structs/Sprite.h"

/* moves the tiles of a group of sprites so that the first starts at a tile */
void SetSpritesTile(struct Sprite **sprites, u32 count, s32 tile) {
    u32 first = (*sprites)->tile;
    u32 i;

    for (i = 0; i < count; i++) {
        struct Sprite *sprite = *sprites++;

        sprite->tile = sprite->tile + tile - first;
    }
}

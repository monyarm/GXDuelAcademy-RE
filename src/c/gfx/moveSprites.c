#include "global.h"
#include "structs/Sprite.h"

/* moves a group of sprites so that the first is at a position (y << 16 | x) */
void MoveSprites(struct Sprite **sprites, u32 count, u32 position) {
    s32 x = sprites[0]->x, y = sprites[0]->y;
    u32 i;

    for (i = 0; i < count; i++) {
        struct Sprite *sprite = *sprites;

        sprite->x = position + (sprite->x - x);
        sprite->y = (SCREEN_Y(position)) + ((*sprites++)->y - y);
    }
}

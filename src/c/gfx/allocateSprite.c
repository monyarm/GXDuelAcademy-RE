#include "global.h"
#include "structs/SysState.h"

/* NULL if all are in use */
struct Sprite *AllocateSprite(s16 x, s16 y, u16 tile) {
    struct SpriteList *list = SysState.sprites;

    if (list != NULL) {
        struct Sprite *sprite = list->sprites;
        s32 i;
        for (i = 0; i < SPRITE_COUNT && sprite->flags & SPRITE_USED; i++) sprite++;
        if (i != SPRITE_COUNT) {
            sprite->x = x;
            sprite->y = y;
            sprite->origin_x = 0;
            sprite->origin_y = 0;
            sprite->tile = tile;
            sprite->palette = 0;
            sprite->shape = 0;
            sprite->flags = SPRITE_USED;
            sprite->scale_x = 0x100;
            sprite->scale_y = 0x100;
            sprite->angle = 0;
            sprite->depth = 0;
            sprite->anime = NULL;
            return sprite;
        }
    }
    return NULL;
}

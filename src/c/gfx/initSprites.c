#include "global.h"
#include "structs/Sprite.h"
#include "structs/SysState.h"

void CallsFastClearMemory(void *dst, u32 size);
void ClearSprites(void *oam);

/* takes the memory for the sprites, clears it and OBJ VRAM */
void InitSprites(void *memory) {
    struct SpriteList *list = memory;
    struct Sprite *sprite = list->sprites;
    u32 i;

    SysState.sprites = list;
    CallsFastClearMemory(list, sizeof(struct SpriteList));
    SysState.gfx_flags |= GFX_SPRITES;
    for (i = 0; i < SPRITE_COUNT; i++) {
        sprite->x = 0;
        sprite->y = 0;
        sprite->tile = 0;
        sprite->palette = 0;
        sprite->shape = 0;
        sprite->flags = 0;
        sprite->scale_x = 0x100;
        sprite->scale_y = 0x100;
        sprite->angle = 0;
        SET_SPRITE_ORDER(sprite, 31);
        SET_SPRITE_PRIORITY(sprite, 3);
        sprite->anime = NULL;
        sprite++;
    }
    ClearSprites(list->oam);
}

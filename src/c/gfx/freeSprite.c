#include "global.h"
#include "structs/SysState.h"

void FreeSprite(struct Sprite *sprite) {
    if (SysState.sprites != NULL) {
        sprite->flags =
            (sprite->flags & (u16) ~(SPRITE_USED | SPRITE_AFFINE | SPRITE_HIDDEN)) | SPRITE_HIDDEN;
        sprite->depth = 0x7F; /* behind all others */
    }
}

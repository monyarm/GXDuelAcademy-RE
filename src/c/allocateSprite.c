#include "global.h"
#include "structs/SysState.h"
#include "structs/Unk1DC.h"

/* the memory SysState.unk_1D4 points at */
struct SpriteList
{
    u8 unk_0[0x508];
    struct ObjWindowPiece sprites[128];
};

/* takes a free sprite and puts it at (x, y); NULL if all are in use */
struct ObjWindowPiece *AllocateSprite(s16 x, s16 y, u16 tile) {
    struct SpriteList *list = (struct SpriteList *)SysState.unk_1D4;

    if (list != NULL) {
        struct ObjWindowPiece *sprite = list->sprites;
        s32 i;
        for (i = 0; i < 128 && sprite->flags & 1; i++) sprite++;
        if (i != 128) {
            sprite->x = x;
            sprite->y = y;
            sprite->unk_4 = 0;
            sprite->unk_6 = 0;
            sprite->unk_8_0 = tile;
            sprite->unk_8_12 = 0;
            sprite->tile = 0;
            sprite->flags = 1;
            sprite->scale_x = 0x100;
            sprite->scale_y = 0x100;
            sprite->unk_12 = 0;
            sprite->unk_14 = 0;
            sprite->unk_18 = 0;
            return sprite;
        }
    }
    return NULL;
}

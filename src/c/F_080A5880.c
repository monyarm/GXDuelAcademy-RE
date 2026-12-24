#include "global.h"
#include "structs/SysState.h"
#include "structs/Unk1DC.h"

void FreeSprite(void *);

s32 F_080A5880(void) {
    struct Unk1DC *screen = (struct Unk1DC *)SysState.unk_1DC;
    u32 i;

    for (i = 0; i < screen->picture_sprite_count; i++) FreeSprite(screen->picture_sprites[i]);
    return 1;
}

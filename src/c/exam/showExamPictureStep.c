#include "global.h"
#include "structs/SysState.h"
#include "structs/Unk1DC.h"

s32 ShowExamPictureStep(void) {
    struct Unk1DC *screen = SysState.unk_1DC;
    u32 i;

    for (i = 0; i < screen->picture_sprite_count; i++) screen->picture_sprites[i]->flags &= ~0x300;
    return 1;
}

#include "global.h"
#include "structs/SysState.h"
#include "structs/Unk1DC.h"

s32 HideExamPictureStep(void) {
    struct Unk1DC *screen = SysState.unk_1DC;
    u32 i;

    for (i = 0; i < screen->picture_sprite_count; i++) screen->picture_sprites[i]->flags |= 0x200;
    return 1;
}

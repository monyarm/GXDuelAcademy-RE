#include "global.h"
#include "structs/SaveData.h"
#include "game/save.h"

extern struct
{
    u8 unk_0;
    u8 frame;
} UnkRam_020281F8;

void F_08092210(void);

s32 F_080925D8(void) {
    F_08092210();
    if (++UnkRam_020281F8.frame >= 16 >> (SAVE_ANIMATION_SPEED + 1)) {
        UnkRam_020281F8.frame = 16 >> (SAVE_ANIMATION_SPEED + 1);
        return 1;
    }
    return 0;
}

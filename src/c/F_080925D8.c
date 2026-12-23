#include "global.h"
#include "structs/SaveData.h"
#include "game/save.h"

extern struct
{
    u8 unk_0;
    u8 frame;
} MovingCard;

void F_08092210(void);

s32 F_080925D8(void) {
    F_08092210();
    if (++MovingCard.frame >= 16 >> (SAVE_ANIMATION_SPEED + 1)) {
        MovingCard.frame = 16 >> (SAVE_ANIMATION_SPEED + 1);
        return 1;
    }
    return 0;
}

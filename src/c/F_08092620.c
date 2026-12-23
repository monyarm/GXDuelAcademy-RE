#include "global.h"
#include "structs/SaveData.h"
#include "structs/DuelFieldState.h"

extern u32 MovingCard;

struct Off0
{
    u8 _pad0[4];
    u16 m4;
};
s32 F_08092620(void) {
    s32 v0;
    s32 v1;
    switch (*(u8 *)&MovingCard) {
        case 0:
            F_08092210();
            v0 = ((u8 *)&MovingCard)[2];
            ((u8 *)&MovingCard)[2] = v0 + 1;
            if ((u8)(v0 + 1) > (s32)__divsi3(32, SAVE_ANIMATION_SPEED + 1))
                *(u8 *)&MovingCard = *(u8 *)&MovingCard + 1;
            return 0;
        case 1:
            F_08092210();
            v1 = ((u8 *)&MovingCard)[1];
            if (v1 != 0) {
                ((u8 *)&MovingCard)[1] = v1 - 1;
                if (v1 - 1 << 24 == 0) {
                    *(u8 *)&MovingCard = *(u8 *)&MovingCard + 1;
                    ((struct Off0 *)&DuelFieldState)->m4 = 65503 & ((struct Off0 *)&DuelFieldState)->m4;
                }
            } else {
                *(u8 *)&MovingCard = *(u8 *)&MovingCard + 1;
                ((struct Off0 *)&DuelFieldState)->m4 = 65503 & ((struct Off0 *)&DuelFieldState)->m4;
            }
            return 0;
        default:
            return 1;
    }
}

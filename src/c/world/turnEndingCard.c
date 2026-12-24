#include "global.h"
#include "structs/TextState.h"
#include "structs/EndingScreen.h"
#include "structs/SysState.h"

extern const void *const scene_card_rotation_hero_signal[];
void CallsFastClearMemory(void *dst, u32 size);
void F_080DA768(void);
void F_080DA51C(u32, u32, u32, const void *scene, u32);

/* turns the card over, one of 12 pictures every 6 frames */
s32 TurnEndingCard(void) {
    switch (EndingScreen.substep) {
        case 0:
            CallsFastClearMemory((u8 *)&VRAM + 0xE800, 0x800);
            REG_BLDCNT = 0x3E41;
            REG_BLDALPHA = 0x1000;
            EndingScreen.unk_4 = 0;
            EndingScreen.substep++;
            break;
        case 1:
            EndingScreen.unk_4++;
            if ((u8)(EndingScreen.unk_4 % 6u) == 0) {
                u8 picture = EndingScreen.unk_4 / 6u;
                if (picture > 11) {
                    SysState.vblank_callback = F_080DA768;
                    EndingScreen.unk_4 = 0;
                    EndingScreen.substep++;
                } else F_080DA51C(0, 16, 1, scene_card_rotation_hero_signal[picture], 0x1E00);
            }
            break;
        default:
            return 1;
    }
    return 0;
}

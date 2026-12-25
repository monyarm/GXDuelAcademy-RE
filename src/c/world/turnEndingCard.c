#include "global.h"
#include "structs/TextState.h"
#include "structs/EndingScreen.h"
#include "structs/SysState.h"

extern const void *const scene_card_rotation_hero_signal[];
void CallsFastClearMemory(void *dst, u32 size);
void UpdateEndingOnVBlank(void);
void LoadEndingPicture(u32, u32, u32, const void *scene, u32);

/* turns the card over, one of 12 pictures every 6 frames */
s32 TurnEndingCard(void) {
    switch (EndingScreen.substep) {
        case 0:
            CallsFastClearMemory(BG_MAP(29), 0x800);
            REG_BLDCNT = BLDCNT_STD | BLDCNT_TOP(BLDCNT_BG0) |
                         BLDCNT_BOT(BLDCNT_BG1 | BLDCNT_BG2 | BLDCNT_BG3 | BLDCNT_OBJ | BLDCNT_BACKDROP);
            REG_BLDALPHA = BLDALPHA_BUILD(0, BLEND_FULL);
            EndingScreen.count = 0;
            EndingScreen.substep++;
            break;
        case 1:
            EndingScreen.count++;
            if ((u8)(EndingScreen.count % 6u) == 0) {
                u8 picture = EndingScreen.count / 6u;
                if (picture > 11) {
                    SysState.vblank_callback = UpdateEndingOnVBlank;
                    EndingScreen.count = 0;
                    EndingScreen.substep++;
                } else LoadEndingPicture(0, 16, 1, scene_card_rotation_hero_signal[picture], 0x1E00);
            }
            break;
        default:
            return 1;
    }
    return 0;
}

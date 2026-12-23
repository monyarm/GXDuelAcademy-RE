#include "global.h"
#include "structs/SaveData.h"
#include "game/fade.h"
#include "game/save.h"
#include "structs/ScreenWork.h"
#include "structs/SysState.h"

extern u8 UnkRam_0202B0D0[];
void ResetBgAffine(void);
void F_080E27CC(void);
void BgResetOffsets(void);
void ClearScreenFade(void);
void *SetTextCanvas(void *pixels);
void F_080E7048(void);
void F_080E6F5C(u16 choice);
void F_080E70B8(void);
u16 FadeIn(s32 speed);

/* shows the language selection */
u32 StartLanguageSelect(void) {
    switch (SysState.step_3) {
        case 0:
            SysState.unk_174 = 0;
            REG_DISPCNT = 0;
            SysState.step_3 = SysState.unk_174 + 1;
            break;
        case 1:
            ResetBgAffine();
            F_080E27CC();
            BgResetOffsets();
            ClearScreenFade();
            SetTextCanvas(UnkRam_0202B0D0);
            F_080E7048();
            F_080E6F5C(*(u16 *)&ScreenWork);
            F_080E70B8();
            SysState.step_3++;
            break;
        default:
            REG_DISPCNT |= 256;
            return FadeIn(SAVE_ANIMATION_SPEED + 1);
    }
    return 0;
}

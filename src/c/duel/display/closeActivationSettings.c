#include "global.h"
#include "game/save.h"
#include "structs/DuelState.h"
#include "structs/SaveData.h"
#include "structs/ScreenWork.h"
#include "structs/SysState.h"

s32 FadeOut(s32 speed);
void ClearScreenFade(void);
void BgResetOffsets(void);
void F_0808BE1C(void);
void SetCardEffectFlags(u32 location, u32 settings);
void QueueDuelCommandThreeArgs(u16 command, u16 a, u16 b, u16 c);

/* of the card in the duel (`in_duel`), or into the save */
s32 CloseActivationSettings(u16 in_duel) {
    F_0808BE1C();
    if (FadeOut(SAVE_ANIMATION_SPEED + 1)) {
        ClearScreenFade();
        BgResetOffsets();
        if (in_duel != 0) {
            SetCardEffectFlags(DuelState.settings_location, ACTIVATION_SETTING_SCREEN->unk_10);
            if (SysState.duel_linked)
                QueueDuelCommandThreeArgs(0xF03F, DuelState.settings_location,
                                          *(u16 *)&ACTIVATION_SETTING_SCREEN->unk_10,
                                          ((u16 *)&ACTIVATION_SETTING_SCREEN->unk_10)[1]);
        } else {
            u32 index = ACTIVATION_SETTING_SCREEN->card - 1;

            SaveData.cards[index].effect_flags = ACTIVATION_SETTING_SCREEN->unk_10;
        }
        REG_DISPCNT = 0;
        SysState.vblank_callback = NULL;
        ACTIVATION_SETTING_SCREEN->unk_0[0] = 0;
        *(u16 *)&ACTIVATION_SETTING_SCREEN->unk_14[4] = 0;
        return 1;
    }
    return 0;
}

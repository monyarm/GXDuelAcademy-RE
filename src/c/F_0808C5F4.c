#include "global.h"
#include "structs/ScreenWork.h"

void FastClearMemory(void *, s32);
u32 F_0800F898(u16);
s32 F_0800DB44(u16);

void F_0808C5F4(u16 card, u32 a1) {
    FastClearMemory(ACTIVATION_SETTING_SCREEN, sizeof(struct ActivationSettingScreen));
    ACTIVATION_SETTING_SCREEN->card = card;
    ACTIVATION_SETTING_SCREEN->unk_C = F_0800F898(card);
    ACTIVATION_SETTING_SCREEN->unk_10 = a1;
    if (!F_0800DB44(card)) {
        ACTIVATION_SETTING_SCREEN->unk_C &= ~MASK_BIT(17);
        ACTIVATION_SETTING_SCREEN->unk_10 &= ~MASK_BIT(17);
        ACTIVATION_SETTING_SCREEN->unk_C &= ~MASK_BIT(18);
        ACTIVATION_SETTING_SCREEN->unk_10 &= ~MASK_BIT(18);
    }
}

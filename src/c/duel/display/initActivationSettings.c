#include "global.h"
#include "game/activation_settings.h"
#include "structs/CardEffectArgs.h"

void FastClearMemory(void *, s32);

void InitActivationSettings(u16 card, u32 settings) {
    FastClearMemory(ACTIVATION_SETTING_SCREEN, sizeof(struct ActivationSettingScreen));
    ACTIVATION_SETTING_SCREEN->card = card;
    ACTIVATION_SETTING_SCREEN->allowed = GetCardEffectFlags(card);
    ACTIVATION_SETTING_SCREEN->settings = settings;
    if (!ActsInDamageStep(card)) {
        ACTIVATION_SETTING_SCREEN->allowed &= ~MASK_BIT(CARD_EFFECT_EVENT_BEFORE_DAMAGE_CALCULATION);
        ACTIVATION_SETTING_SCREEN->settings &= ~MASK_BIT(CARD_EFFECT_EVENT_BEFORE_DAMAGE_CALCULATION);
        ACTIVATION_SETTING_SCREEN->allowed &= ~MASK_BIT(CARD_EFFECT_EVENT_18);
        ACTIVATION_SETTING_SCREEN->settings &= ~MASK_BIT(CARD_EFFECT_EVENT_18);
    }
}

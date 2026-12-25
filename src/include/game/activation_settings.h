#ifndef GAME_ACTIVATION_SETTINGS_H
#define GAME_ACTIVATION_SETTINGS_H

#include "structs/ScreenWork.h"

extern const u16 activation_setting_events[];
s32 GetActivationSettingCount(void);
s32 GetActivationSettingFlags(void);
u32 GetCardEffectFlags(u16 card);
/* the card's effect can be used in the damage step */
s32 ActsInDamageStep(u16 card);
void DrawActivationSettings(void);
void DrawActivationSettingRow(s32 row);
void LoadActivationSettingCard(u16 in_duel);

/* the first row of pixels of the line the cursor is on; WIN0 shows it brighter */
#define SETTING_CURSOR_Y ((ACTIVATION_SETTING_SCREEN->cursor_line - 1) * 32 + 16)

#endif

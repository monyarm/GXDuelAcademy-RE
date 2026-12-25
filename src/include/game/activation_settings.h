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

/* the OBJ tiles of the dialog */
enum ActivationSettingTile
{
    SETTING_TILE_CHECK_MARK = 512,
    SETTING_TILE_TITLE = 640,
    SETTING_TILE_CARD_FRAME = 704,
    SETTING_TILE_CARD_PICTURE = 712,
    SETTING_TILE_ATTRIBUTE = 840,
    SETTING_TILE_SUBTYPE = 842, /* of a Spell or Trap */
    SETTING_TILE_TIME = 844,
    SETTING_TILE_CARD_NUMBER = 904,
    SETTING_TILE_TIME_DIGITS = 908,
};

/* the first row of pixels of the line the cursor is on; WIN0 shows it brighter */
#define SETTING_CURSOR_Y ((ACTIVATION_SETTING_SCREEN->cursor_line - 1) * 32 + 16)

#endif

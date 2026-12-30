#include "global.h"
#include "game/pda_settings.h"
#include "structs/SysState.h"

void AddFlippedOamEntry(u32 position, u32 shape, u32 tile, u32 flip);

#define ARROW_TILE OBJ_TILE(0x30C, 1, 2)
#define SPEED_TILE OBJ_TILE(0x30D, 1, 2)

/* one of a setting's two values, a picture of 8 by 2 tiles beside the other's; DrawPdaSettingNames draws them */
#define DRAW_VALUE(x, width, tile) \
    chosen = 1 & ~chosen;          \
    for (i = 0; i < 2; i++)        \
        AddOamEntry(POSITION(chosen *(width) + i * 32 + (x), 86), OBJ_32x16, chosen * 16 + i * 4 + (tile));
/* the left one is value 1; the chosen one has the higher priority */
#define DRAW_VALUES(x, width, tile)            \
    DRAW_VALUE(x, width, OBJ_TILE(tile, 1, 0)) \
    DRAW_VALUE(x, width, OBJ_TILE(tile, 2, 0))

/* the chosen setting's name and its values, on the right */
void DrawChosenSetting(void) {
    u16 chosen = 0;
    s32 i;

    for (i = 0; i < 4; i++) {
        AddOamEntry(POSITION(i * 32 + 120, 58), OBJ_32x16,
                    i * 4 + PdaSettings.row * 64 + OBJ_TILE(0x100, 1, 0));
        AddOamEntry(POSITION(i * 32 + 120, 58), OBJ_32x16,
                    i * 4 + PdaSettings.row * 64 + OBJ_TILE(0x110, 1, 0));
    }
    switch (PdaSettings.row) {
        case SETTING_ANIMATION_SPEED:
            if (SysState.frame_count / 16 & 1) {
                if (PdaSettings.animation_speed != 0)
                    AddFlippedOamEntry(POSITION(142, 86), OBJ_8x16, ARROW_TILE, OBJ_ATTR1_HFLIP);
                if (PdaSettings.animation_speed < 3u) AddOamEntry(POSITION(210, 86), OBJ_8x16, ARROW_TILE);
            }
            /* as many marks as the speed, in the middle, and an animation that is as fast */
            for (i = 0; i <= PdaSettings.animation_speed; i++) {
                s32 x = i * 9 + 162;

                AddOamEntry(POSITION((u16)((3 - PdaSettings.animation_speed) * 9 / 2 + 1) + x, 78), OBJ_8x16,
                            i + SPEED_TILE);
            }
            ObjAnimeDraw(&PdaSettings.cursor, POSITION(168, 78), 0, 1);
            for (i = 0; i <= PdaSettings.animation_speed; i++) ObjAnimeUpdate(&PdaSettings.cursor);
            return;
        case SETTING_CONFIRM_ACTIVATION:
            chosen = PdaSettings.confirm_activation;
            DRAW_VALUES(133, 27, 0x240)
            return;
        case SETTING_SIMPLE_BATTLE:
            chosen = PdaSettings.simple_battle;
            break;
        case SETTING_CUT_INS:
            chosen = PdaSettings.show_cut_ins;
            break;
        case SETTING_CARD_NAMES:
            chosen = PdaSettings.japanese_names;
            DRAW_VALUES(121, 52, 0x280)
            return;
    }
    DRAW_VALUES(121, 52, 0x2C0)
}

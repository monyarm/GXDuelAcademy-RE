#include "global.h"
#include "structs/ScreenWork.h"
#include "game/activation_settings.h"
#include "game/gfx.h"
#include "structs/Duelist.h"

s32 IsDuelTimed(void);
void DrawTimeLeft(u32 time);
void AddOamEntry8bpp(u32 position, u32 shape, u16 tile);

/* the list is endless */
#define DRAW_CHECK_MARK(row, y)                                                         \
    if (row < 0) row += GetActivationSettingCount();                                    \
    else if (row >= GetActivationSettingCount()) row -= GetActivationSettingCount();    \
    if (MASK_BIT(activation_setting_events[row]) & ACTIVATION_SETTING_SCREEN->settings) \
    AddOamEntry(SCREEN_POSITION(0, y), OBJ_16x16, OBJ_TILE(SETTING_TILE_CHECK_MARK, 3, 10))

/* the sprites of the dialog: the title, the card, the time left, and a mark at the rows that are on (one more
   than shown at each end, for the scrolling) */
void DrawActivationSettings(void) {
    s32 i;

    for (i = 0; i < 3; i++) {
        u16 tile = OBJ_TILE(i * 4 + SETTING_TILE_TITLE, 0, 7);

        AddOamEntry(SCREEN_POSITION(144 + i * 32, 0), OBJ_ATTR0_WINDOW | OBJ_32x16, tile);
        AddOamEntry(SCREEN_POSITION(144 + i * 32, 0), OBJ_32x16, tile);
    }
    AddOamEntry(SCREEN_POSITION(0, 112), OBJ_64x64, OBJ_TILE(SETTING_TILE_CARD_FRAME, 0, 11));
    AddOamEntry8bpp(SCREEN_POSITION(4, 124), OBJ_32x32, SETTING_TILE_CARD_PICTURE / 2);
    AddOamEntry(SCREEN_POSITION(48, 120), OBJ_32x8, OBJ_TILE(SETTING_TILE_CARD_NUMBER, 0, 7));
    AddOamEntry(SCREEN_POSITION(80, 144), OBJ_16x16, OBJ_TILE(SETTING_TILE_ATTRIBUTE, 0, 14));
    AddOamEntry(SCREEN_POSITION(96, 144), OBJ_16x16, OBJ_TILE(SETTING_TILE_SUBTYPE, 0, 15));
    if (ACTIVATION_SETTING_SCREEN->in_duel && IsDuelTimed()) DrawTimeLeft(Duelist[0].timer);
    switch (ACTIVATION_SETTING_SCREEN->step) {
        case SETTINGS_IDLE:
            for (i = 0; i < 6; i++) {
                s32 row = ACTIVATION_SETTING_SCREEN->row - ACTIVATION_SETTING_SCREEN->cursor_line + i;

                DRAW_CHECK_MARK(row, 504 + i * 32);
            }
            break;
        case SETTINGS_CURSOR_UP:
            for (i = 0; i < 6; i++) {
                s32 row = ACTIVATION_SETTING_SCREEN->row - ACTIVATION_SETTING_SCREEN->cursor_line + i;

                row++;

                DRAW_CHECK_MARK(row, 504 + i * 32);
            }
            REG_WIN0V = HALFWORD(SETTING_CURSOR_Y + 32 - ACTIVATION_SETTING_SCREEN->frames * 8,
                                 SETTING_CURSOR_Y - ACTIVATION_SETTING_SCREEN->frames * 8);
            break;
        case SETTINGS_CURSOR_DOWN:
            for (i = 0; i < 6; i++) {
                s32 row = ACTIVATION_SETTING_SCREEN->row - ACTIVATION_SETTING_SCREEN->cursor_line + i;

                row--;

                DRAW_CHECK_MARK(row, 504 + i * 32);
            }
            REG_WIN0V = HALFWORD(SETTING_CURSOR_Y + 32 + ACTIVATION_SETTING_SCREEN->frames * 8,
                                 SETTING_CURSOR_Y + ACTIVATION_SETTING_SCREEN->frames * 8);
            break;
        case SETTINGS_LIST_UP:
            for (i = 0; i < 6; i++) {
                s32 next = ACTIVATION_SETTING_SCREEN->row + 1;
                s32 row = next - ACTIVATION_SETTING_SCREEN->cursor_line + i;

                DRAW_CHECK_MARK(row, 512 + i * 32 + ACTIVATION_SETTING_SCREEN->frames * 8);
            }
            break;
        case SETTINGS_LIST_DOWN:
            for (i = 0; i < 6; i++) {
                s32 next = ACTIVATION_SETTING_SCREEN->row - 1;
                s32 row = next - ACTIVATION_SETTING_SCREEN->cursor_line + i;

                DRAW_CHECK_MARK(row, 496 + i * 32 - ACTIVATION_SETTING_SCREEN->frames * 8);
            }
            break;
    }
}

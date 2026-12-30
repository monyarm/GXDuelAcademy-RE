#include "global.h"
#include "game/pda_settings.h"
#include "game/text.h"
#include "strings/system_string.h"
#include "structs/TextState.h"

extern const char *pda_setting_names[];
void CopyCanvasRows(void *dst, u32 row, u32 rows);

/* the canvas to 2D tiles: its two rows of tiles lie 32 tiles apart */
#define COPY_CANVAS(tile)                         \
    CopyCanvasRows(OBJ_TILE_ADDRESS(tile), 0, 1); \
    CopyCanvasRows(OBJ_TILE_ADDRESS((tile) + 32), 1, 1)
#define NAME_TILE(row) ((u16)(row) * 32)

#define DRAW_OUTLINED(x, y, text)                    \
    DrawText(x, y, TEXT_OUTLINE | TEXT_WHITE, text); \
    DrawText(x, y, TEXT_DARK_GRAY, text)

/* a value in the middle of its 64 pixels */
#define DRAW_VALUE(text, tile)      \
    {                               \
        s32 x;                      \
                                    \
        InitTextCanvas(8, 2);       \
        width = GetTextWidth(text); \
        x = (64 - width) / 2;       \
        DRAW_OUTLINED(x, 3, text);  \
        COPY_CANVAS(tile);          \
    }

/* the settings' names, each also as an outline alone, and their values; a text that is too wide in the small font */
void DrawPdaSettingNames(void) {
    s32 i;
    const char *text;
    u16 width;
    s32 x;
    s32 y;

    TextState.pixels_4bpp = 1;
    for (i = 0; i < SETTINGS_COUNT; i++) {
        TextState.large = 1;
        InitTextCanvas(16, 2);
        width = GetTextWidth(pda_setting_names[i]);
        y = 3;
        if (width > 81) {
            TextState.large = 0;
            width = GetTextWidth(pda_setting_names[i]);
            y = 4;
        }
        x = (120 - width) / 2;
        DrawText(x, y, TEXT_OUTLINE | TEXT_WHITE, pda_setting_names[i]);
        CopyCanvasRows(OBJ_TILE_ADDRESS(272 + NAME_TILE(i * 2)), 0, 1);
        CopyCanvasRows(OBJ_TILE_ADDRESS(272 + NAME_TILE(i * 2 + 1)), 1, 1);
        InitTextCanvas(16, 2);
        DrawText(x, y, TEXT_DARK_GRAY, pda_setting_names[i]);
        CopyCanvasRows(OBJ_TILE_ADDRESS(256 + NAME_TILE(i * 2)), 0, 1);
        CopyCanvasRows(OBJ_TILE_ADDRESS(256 + NAME_TILE(i * 2 + 1)), 1, 1);
    }
    TextState.large = 1;
    InitTextCanvas(8, 2);
    text = str_manual;
    width = GetTextWidth(text);
    y = 3;
    if (width > 51) {
        TextState.large = 0;
        y = 4;
    }
    DRAW_OUTLINED(1, y, text);
    COPY_CANVAS(576);
    InitTextCanvas(8, 2);
    text = str_auto;
    width = GetTextWidth(text);
    {
        s32 x = 63 - width;

        DRAW_OUTLINED(x, y, text);
        COPY_CANVAS(592);
    }
#if REGION_JP
    TextState.large = 1;
    DRAW_VALUE(str_alphabet, 640)
    DRAW_VALUE(str_normal_names, 656)
#endif
    TextState.large = 1;
    DRAW_VALUE(str_on, 704)
    DRAW_VALUE(str_off, 720)
    TextState.pixels_4bpp = 0;
    *OBJ_COLOR(8) = 0;
    *OBJ_COLOR(24) = 0xFFFF;
}

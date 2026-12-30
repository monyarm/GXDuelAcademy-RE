#include "global.h"
#include "card_types.h"
#include "game/outlined_text.h"
#include "sheets.h"
#include "structs/DuelFieldState.h"
#include "structs/PromptState.h"
#include "structs/TextState.h"
#include "video.h"

extern const u8 ui_duel_cursor_pal[];
extern const u8 dragon_icon[], icon_palettes[], icon_attribute_large_light[],
    icon_attribute_large_light_pal[];
extern const char *type_names[], *attribute_names[];

void InitMessageCanvas(void);
u16 DrawPromptLine(u32 x, u32 y, const char *text);
void CopyTilesToObjColumns(void *dst, const void *tiles, u16 width, u16 height, u16 stride);
void LoadLifePointsFrame(u8 width, u8 height, u16 tile);
void DrawTextOnObj(void *dst, u16 background);
void CopyTextToObj(void *dst, u16 background);

#define DRAW_CHOICE(n)                \
    PromptState.choice_y[n] = y + 11; \
    y = DrawPromptLine(20, y + 1, PromptState.lines[1 + (n)])

/* the icons to choose from, ten to a row, in the palette of the one the cursor starts on: the refused answer */
#define LOAD_ICONS(count, icons, palettes)                                              \
    LOAD_PALETTES(OBJ_PALETTE(11), ui_duel_cursor_pal, 1);                              \
    if (PromptState.refused_answer != 0) {                                              \
        PromptState.cursor = PromptState.refused_answer - 1;                            \
        LoadDataInWordChuncks(OBJ_PALETTE(12), palettes + PromptState.cursor * 32, 32); \
    } else LoadDataInWordChuncks(OBJ_PALETTE(12), palettes, 32);                        \
    for (i = 1; i <= count; i++) {                                                      \
        s32 column = (i - 1) % 10 * 2;                                                  \
        s32 row = (i - 1) / 10 * 64 + 0x380;                                            \
                                                                                        \
        LoadTiles2D(OBJ_TILE_ADDRESS(column + row), icons + (i - 1) * 128, 2, 2);       \
    }

#define DRAW_ANSWER_NAME(names)                       \
    InitTextCanvas(26, 2);                            \
    TextState.ascii = USES_ASCII_FONT();              \
    TextState.large = 1;                              \
    SELECT_FONT_GLYPHS();                             \
    DrawText(2, 2, TEXT_OUTLINE | 11, names[answer]); \
    DrawText(2, 2, color, names[answer]);             \
    CopyTextToObj(OBJ_TILE_ADDRESS(0x340), 0)

/* loads the box of the question in PromptState, as high as its text and answers need */
void DrawQuestion(void) {
    s32 y = 1;
    s32 i;
    u8 rows;
    s32 tile;
    u16 color, answer;

    InitMessageCanvas();
    if (PromptState.lines[0][0]) y = DrawPromptLine(1, 1, PromptState.lines[0]);
    switch (PromptState.kind) {
        case PROMPT_MESSAGE:
            PromptState.choice_y[0] = y - 3;
            break;
        case PROMPT_YES_NO:
            DRAW_CHOICE(0);
            DRAW_CHOICE(1);
            break;
        case PROMPT_TWO_CHOICES:
            DRAW_CHOICE(0);
            y += 8;
            DRAW_CHOICE(1);
            break;
        case PROMPT_THREE_CHOICES:
            DRAW_CHOICE(0);
            DRAW_CHOICE(1);
            DRAW_CHOICE(2);
            break;
        case PROMPT_CARD_POSITION:
            PromptState.choice_y[0] = y + 14;
            y += 28;
            LoadTiles2D(OBJ_TILE_ADDRESS(0x40), ui_duel_cursor, 4, 4);
            if (PromptState.player)
                CopyTilesToObjColumns(OBJ_TILE_ADDRESS(0x84), ui_duel_cursor + 18 * 32, 2, 2, 4);
            else CopyTilesToObjColumns(OBJ_TILE_ADDRESS(0x84), ui_duel_cursor + 26 * 32, 2, 2, 4);
            CopyTilesToObjColumns(OBJ_TILE_ADDRESS(0x44), ui_duel_cursor + 16 * 32, 2, 2, 4);
            break;
        case PROMPT_TYPE:
            PromptState.choice_y[0] = 0;
            y += 48;
            LOAD_ICONS(TYPE_REPTILE, dragon_icon, icon_palettes);
            break;
        case PROMPT_ATTRIBUTE:
            PromptState.choice_y[0] = 0;
            y += 32;
            LOAD_ICONS(ATTR_WIND, icon_attribute_large_light, icon_attribute_large_light_pal);
            break;
        case PROMPT_UNUSED:
            break;
    }

    y -= 2;
    rows = y / 8;
    if (y % 8u) rows++;
    tile = 0x221;
    if (DuelFieldState.speaker & SPEAKER_PORTRAIT_SHOWN) {
        if (rows < 8) rows = 8;
        tile += 8;
    }
    LoadLifePointsFrame(28, rows + 2, 0x200);
    DrawTextOnObj(OBJ_TILE_ADDRESS(tile), 0);

    color = 15;
    answer = PromptState.refused_answer;
    if (answer == PromptState.cursor + 1) color = 3;
    if (answer == 0) answer = 1;
    switch (PromptState.kind) {
        case PROMPT_YES_NO ... PROMPT_CARD_POSITION:
            break;
        case PROMPT_TYPE:
            DRAW_ANSWER_NAME(type_names);
            break;
        case PROMPT_ATTRIBUTE:
            DRAW_ANSWER_NAME(attribute_names);
            break;
    }
    PromptState.box_height = (rows + 2) * 8;
}

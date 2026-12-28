#include "global.h"
#include "sheets.h"
#include "structs/TextState.h"
#include "game/gfx.h"
#include "game/text.h"
#include "structs/PromptState.h"
extern const char *const type_names[];
extern const char *const attribute_names[];
extern const u8 ui_duel_cursor_pal[];
void DrawOfferedTypeName(s32 is_attribute) {
    u16 color = 15;
    const char *text;
    if (is_attribute) {
        const char *const *names = attribute_names;
        u32 type = PromptState.cursor;
        type++;
        text = names[type];
    } else {
        const char *const *names = type_names;
        u32 type = PromptState.cursor;
        type++;
        text = names[type];
    }
    LOAD_PALETTES(OBJ_PALETTE(12), ui_duel_cursor_pal, 1);
    if (PromptState.refused_answer == PromptState.cursor + 1) color = 3;
    InitTextCanvas(26, 2);
    TextState.ascii = USES_ASCII_FONT();
    TextState.large = 1;
    SELECT_FONT_GLYPHS();
    DrawText(2, 2, TEXT_OUTLINE | 11, text);
    DrawText(2, 2, color, text);
    CopyTextToObj(OBJ_TILE_ADDRESS(0x340), 0);
}

#include "global.h"
#include "structs/TextState.h"
#include "game/gfx.h"
#include "game/text.h"
#include "structs/PromptState.h"
extern const char *const type_names[];
extern const char *const attribute_names[];
extern const u8 ui_duel_cursor_pal[];
void F_080955A8(s32 a0) {
    u16 color = 15;
    const char *text;
    if (a0) {
        const char *const *names = attribute_names;
        u32 type = PromptState.unk_814;
        type++;
        text = names[type];
    } else {
        const char *const *names = type_names;
        u32 type = PromptState.unk_814;
        type++;
        text = names[type];
    }
    LoadDataInWordChuncks((u8 *)&OBJ_PLTT + 0x180, ui_duel_cursor_pal, 32);
    if (PromptState.unk_812 == PromptState.unk_814 + 1) color = 3;
    InitTextCanvas(26, 2);
    TextState.ascii = USES_ASCII_FONT();
    TextState.large = 1;
    SELECT_FONT_GLYPHS();
    DrawText(2, 2, TEXT_OUTLINE | 11, text);
    DrawText(2, 2, color, text);
    CopyTextToObj((u8 *)&OBJ_VRAM + 0x6800, 0);
}

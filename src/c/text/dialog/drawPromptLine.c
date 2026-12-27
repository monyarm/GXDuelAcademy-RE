#include "global.h"
#include "game/text.h"
#include "structs/DuelFieldState.h"
#include "structs/PromptState.h"
u32 DrawOutlinedWrappedText(u32 x, u32 y, u32 width, u32 font /* line height << 8 | character width */,
                            u32 a4);

u16 DrawPromptLine(u32 x, u32 y, u32 a2) {
    s32 width = 26;

    if (DuelFieldState.unk_1C_0 & 0x80) width = 18;
    y = DrawOutlinedWrappedText(x, y, width, TEXT_CELL(12, 14), a2);
    if (PromptState.kind == PROMPT_MESSAGE && DuelFieldState.prompt_line_x + 12 > width * 8) {
        DuelFieldState.prompt_line_x = x;
        y += 14;
    }
    if (DuelFieldState.unk_1C_0 & 0x80) DuelFieldState.prompt_line_x += 64;
    return y + 14;
}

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
    if (PromptState.kind == PROMPT_MESSAGE && DuelFieldState.unk_1B + 12 > width * 8) {
        DuelFieldState.unk_1B = x;
        y += 14;
    }
    if (DuelFieldState.unk_1C_0 & 0x80) DuelFieldState.unk_1B += 64;
    return y + 14;
}

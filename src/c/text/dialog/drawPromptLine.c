#include "global.h"
#include "game/outlined_text.h"
#include "structs/DuelFieldState.h"
#include "structs/PromptState.h"

u16 DrawPromptLine(u32 x, u32 y, const char *text) {
    s32 width = 26;

    if (DuelFieldState.speaker & SPEAKER_PORTRAIT_SHOWN) width = 18;
    y = DrawOutlinedWrappedText(x, y, width, TEXT_CELL(12, 14), text);
    if (PromptState.kind == PROMPT_MESSAGE && DuelFieldState.prompt_line_x + 12 > width * 8) {
        DuelFieldState.prompt_line_x = x;
        y += 14;
    }
    if (DuelFieldState.speaker & SPEAKER_PORTRAIT_SHOWN) DuelFieldState.prompt_line_x += 64;
    return y + 14;
}

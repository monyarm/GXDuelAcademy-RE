#include "global.h"
#include "structs/TextState.h"
#include "game/text.h"
#include "strings/system_string.h"
/* "No", the string behind "Yes" */
#ifdef REGION_JP
#define STR_NO (str_yes + 6)
#else
#define STR_NO (str_yes + 4)
#endif

void F_0809BD28(void) {
    s32 x;
    TextState.ascii = 0;
    TextState.large = 1;
    SELECT_FONT_GLYPHS();
    InitTextCanvas(16, 2);
    x = 60 - GetTextWidth(str_yes) / 2;
    DrawText(x, 2, 0x2001, str_yes);
    DrawText(x, 2, 15, str_yes);
    CopyTextToObj((u8 *)&OBJ_VRAM + 0x6A00, 0);
    InitTextCanvas(16, 2);
    x = 60 - GetTextWidth(STR_NO) / 2;
    DrawText(x, 2, 0x2001, STR_NO);
    DrawText(x, 2, 15, STR_NO);
    CopyTextToObj((u8 *)&OBJ_VRAM + 0x7200, 0);
}

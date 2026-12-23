#include "global.h"
#include "structs/TextState.h"
#include "game/text.h"

extern struct
{
    u8 unk_0[28];
    s32 unk_1C;
    s32 text_height;
} UnkRam_0200A240;
void F_08003588(const void *text) {
    TextState.ascii = USES_ASCII_FONT();
    TextState.large = 1;
    SELECT_FONT_GLYPHS();
    InitTextCanvasWrap(16, 62, 1, 2);
    DrawText(2, 2, 7, text);
    UnkRam_0200A240.text_height = TextState.bottom + 2;
    UnkRam_0200A240.unk_1C = 0;
    CopyTextToBg((u8 *)&OBJ_VRAM + 0x40, 8);
}

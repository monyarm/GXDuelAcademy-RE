#include "global.h"
#include "structs/TextState.h"
#include "game/text.h"
#include "structs/PdaDuelistsScreen.h"

extern const char empty_text_17D73F4[];

const char *GetDuelistReply(u16 kind, u16 duelist);

/* draws what a duelist answers, first its shadow */
void DrawDuelistReply(u16 kind, u16 duelist, u16 a2) {
    char text[0x800], shadow[0x800];
    const char *reply = GetDuelistReply(kind, duelist);

    if (reply == NULL) reply = empty_text_17D73F4;
    SimpleTextFormatProcessor(shadow, reply, a2, 0);
    SimpleTextFormatProcessor(text, reply, a2, 1);
    TextState.large = 1;
    TextState.pixels_4bpp = 1;
    InitTextCanvasWrap(12, 64, 1, 4);
    DrawText(1, 1, 0x2008, shadow);
    DrawText(1, 1, 7, text);
    CopyCanvasRows((u8 *)&OBJ_VRAM + 0x4000, 0, 15);
    TextState.pixels_4bpp = 0;
    PdaDuelistsScreen.text_height = (TextState.bottom + 7) / 8;
    PdaDuelistsScreen.unk_8 = 0;
}

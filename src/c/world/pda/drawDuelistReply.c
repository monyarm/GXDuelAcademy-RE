#include "global.h"
#include "structs/TextState.h"
#include "game/text.h"
#include "structs/PdaDuelistsScreen.h"

extern const char empty_reply[];

const char *GetDuelistReply(u16 kind, u16 duelist);
void ExpandDuelistReply(char *out, const char *text, u16 meeting_place, u16 colored);

/* draws what a duelist answers, first its shadow */
void DrawDuelistReply(u16 kind, u16 duelist, u16 meeting_place) {
    char text[0x800], shadow[0x800];
    const char *reply = GetDuelistReply(kind, duelist);

    if (reply == NULL) reply = empty_reply;
    ExpandDuelistReply(shadow, reply, meeting_place, 0);
    ExpandDuelistReply(text, reply, meeting_place, 1);
    TextState.large = 1;
    TextState.pixels_4bpp = 1;
    InitTextCanvasWrap(12, 64, 1, 4);
    DrawText(1, 1, TEXT_OUTLINE | 8, shadow);
    DrawText(1, 1, 7, text);
    CopyCanvasRows(OBJ_TILE_ADDRESS(0x200), 0, 15);
    TextState.pixels_4bpp = 0;
    PdaDuelistsScreen.text_height = (TextState.bottom + 7) / 8;
    PdaDuelistsScreen.scroll_row = 0;
}

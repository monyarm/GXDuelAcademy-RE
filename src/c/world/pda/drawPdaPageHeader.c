#include "global.h"
#include "game/text.h"
#include "strings/system_string.h"
#include "structs/PdaScreen.h"
#include "structs/TextState.h"

void FillDuelRecordTextMap(void);

#define DRAW_ENTRY(name)                          \
    DrawCenteredText(0, 44, 2, str_##name, 8, 7); \
    TextState.large = !REGION_JP;                 \
    DrawText(4, 20, TEXT_DARK_GRAY, str_about_##name);

/* the name of the menu's chosen entry and what it is for */
void DrawPdaPageHeader(void) {
    TextState.large = 1;
    TextState.pixels_4bpp = 1;
    InitTextCanvasWrap(11, 13, 1, 2);
    switch (PdaScreen.entry) {
        case PDA_STATUS:
            DRAW_ENTRY(own_status)
            break;
        case PDA_LIMITATION:
            DRAW_ENTRY(limitation)
            break;
        case PDA_CALENDAR:
            DRAW_ENTRY(calendar)
            break;
        case PDA_EDIT_DECK:
            DRAW_ENTRY(edit_deck)
            break;
        case PDA_SAVE:
            DRAW_ENTRY(save)
            break;
        case PDA_SEND_MAIL:
            DRAW_ENTRY(send_mail)
            break;
        case PDA_OPTION:
            DRAW_ENTRY(option)
            break;
        case PDA_TRANSMIT:
            DRAW_ENTRY(transmit)
            break;
    }
    CopyTextToBg(BG_TILE_ADDRESS(2, 330), 0);
    TextState.pixels_4bpp = 0;
    FillDuelRecordTextMap();
}

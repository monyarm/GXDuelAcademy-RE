#include "global.h"
#include "strings/system_string.h"
#include "structs/CardListParams.h"
#include "structs/CardListScreen.h"
#include "structs/SysState.h"
#include "structs/TextState.h"
#include "game/text.h"

void DrawStarsLeft(void);
void CopyCardListMaps(void);
void PutNumberInText(char *dst, const char *template, u32 number, u32 colored, u32 half_width);

/* writes how many cards are still to be chosen from the list */
void DrawChoicesLeft(void) {
    char text[128];
    const char *template;
    u16 *map;
    u32 tile;
    s32 i;

    switch (CardListParams.purpose) {
        case LIST_SHOWN:
        case LIST_PUT_IN_ORDER:
            return;
        case LIST_CHOOSE_TRIBUTES:
            DrawStarsLeft();
            return;
        case LIST_CHOOSE_SOME:
        case LIST_CHOOSE_ANY:
            if (CardListParams.required_count == 1) return;
            template = str_up_to_6_d_7_cards;
            break;
        case LIST_ADD_COUNTERS:
        case LIST_REMOVE_COUNTERS:
            template = str_6_d_7_remaining;
            break;
        default:
            if (CardListParams.required_count == 1) return;
            template = str_6_d_7_cards_remaining;
            break;
    }
    TextState.large = 1;
    InitTextCanvas(29, 2);
    PutNumberInText(text, template, CARDS_LEFT, 0, 1);
    DrawText(4, 2, 0x200B, text);
    PutNumberInText(text, template, CARDS_LEFT, 1, 1);
    DrawText(4, 2, 10, text);
    CopyTextToBg(BG_TILE_ADDRESS(3, 0x9E), 0);
    map = (u16 *)CardListScreen.bg_maps[1];
    map += 23;
    tile = 0x29E;
    for (i = 0; i <= 6; i++) *map++ = tile++;
    map += 25;
    tile += 22;
    for (i = 0; i <= 6; i++) *map++ = tile++;
    if (SysState.vblank_callback == NULL) SysState.vblank_callback = CopyCardListMaps;
}

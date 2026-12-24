#include "global.h"
#include "strings/system_string.h"
#include "structs/CardListParams.h"
#include "structs/CardListScreen.h"
#include "structs/SysState.h"
#include "structs/TextState.h"
#include "game/text.h"

void F_08088D08(void);
void CopyCardListMaps(void);
void F_080E2048(char *dst, const char *template, u32 number, u32 a3, u32 a4);

#define CARDS_LEFT                                                     \
    (CardListParams.required_count >= CardListParams.chosen_count      \
         ? CardListParams.required_count - CardListParams.chosen_count \
         : 0)

/* writes how many cards are still to be chosen from the list */
void DrawChoicesLeft(void) {
    char text[128];
    const char *template;
    u16 *map;
    u32 tile;
    s32 i;

    switch (CardListParams.unk_8_0) {
        case 0:
        case 7:
            return;
        case 5:
            F_08088D08();
            return;
        case 3:
        case 4:
            if (CardListParams.required_count == 1) return;
            template = str_up_to_6_d_7_cards;
            break;
        case 8:
        case 9:
            template = str_6_d_7_remaining;
            break;
        default:
            if (CardListParams.required_count == 1) return;
            template = str_6_d_7_cards_remaining;
            break;
    }
    TextState.large = 1;
    InitTextCanvas(29, 2);
    F_080E2048(text, template, CARDS_LEFT, 0, 1);
    DrawText(4, 2, 0x200B, text);
    F_080E2048(text, template, CARDS_LEFT, 1, 1);
    DrawText(4, 2, 10, text);
    CopyTextToBg((u8 *)&VRAM + 0xD3C0, 0);
    map = (u16 *)CardListScreen.bg_maps[1];
    map += 23;
    tile = 0x29E;
    for (i = 0; i <= 6; i++) *map++ = tile++;
    map += 25;
    tile += 22;
    for (i = 0; i <= 6; i++) *map++ = tile++;
    if (SysState.vblank_callback == NULL) SysState.vblank_callback = CopyCardListMaps;
}

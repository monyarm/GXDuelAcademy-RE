#include "global.h"
#include "structs/TextState.h"
#include "structs/CardListScreen.h"
#include "game/bg.h"

extern const u8 bg_deck[], scene_card_list_filters_types[];
extern const u16 bg_deck_pal_0[], bg_deck_map_0[];

/* the deck screen's background */
void F_080D48F8(void) {
    const u16 *src;
    u16 *dst;
    s32 x, y;

    LoadDataInWordChuncks((u8 *)&VRAM + 0x4000, bg_deck, 0x2000);
    LoadDataInWordChuncks((u8 *)&PLTT + 0x20, bg_deck_pal_0, 64);
    src = bg_deck_map_0;
    dst = CardListScreen.bg_maps[0][0];
    for (y = 0; y < 20; y++) {
        for (x = 0; x < 30; x++) *dst++ = *src++ + 0x1000;
        dst += 2;
    }
    FastClearMemory(CardListScreen.bg_maps[1][2], 128);
    CardPileBackgroundLoad(CardListScreen.bg_maps[1][0], 2, 64, 5, 78, scene_card_list_filters_types);
}

#include "global.h"
#include "game/scene.h"
#include "sheets.h"
#include "structs/TextState.h"
#include "structs/CardListScreen.h"
#include "game/bg.h"

extern const u8 scene_card_list_filters_types[];
extern const u16 bg_deck_pal_0[], bg_deck_map_0[];

void LoadDeckScreenBackground(void) {
    const u16 *src;
    u16 *dst;
    s32 x, y;

    LOAD_TILES(BG_TILE_ADDRESS(1, 0), bg_deck);
    LOAD_PALETTES(BG_PALETTE(1), bg_deck_pal_0, 2);
    src = bg_deck_map_0;
    dst = CardListScreen.bg_maps[0][0];
    for (y = 0; y < 20; y++) {
        for (x = 0; x < 30; x++) *dst++ = *src++ + 0x1000;
        dst += 2;
    }
    FastClearMemory(CardListScreen.bg_maps[1][2], 128);
    LoadSceneToBg(CardListScreen.bg_maps[1][0], 2, 64, 5, 78, scene_card_list_filters_types);
}

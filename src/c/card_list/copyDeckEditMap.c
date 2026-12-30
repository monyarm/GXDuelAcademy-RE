#include "global.h"
#include "game/scene.h"
#include "structs/CardListScreen.h"
#include "structs/SysState.h"

extern const u16 *const bg_deck_edit_maps[];
extern const u16 scene_card_list_filters[];
extern const u16 scene_card_list_filters_types[];
void FastClearMemory(void *dst, s32 size);
void CopyCardListMaps(void);

void CopyDeckEditMap(u16 which) {
    u16 *map = CardListScreen.bg_maps[0][0];
    const u16 *cells = bg_deck_edit_maps[which];
    s32 row, column;

    for (row = 0; row < 20; row++) {
        for (column = 0; column < 30; column++) *map++ = *cells++ + 0x1000;
        map += 2;
    }
    FastClearMemory(&CardListScreen.bg_maps[1][2], 128);
    cells = scene_card_list_filters_types;
    if (CardListScreen.deck_part == DECK_PART_FUSION) {
        switch (which) {
            case 2 ... 4:
                cells = scene_card_list_filters;
        }
    }
    if (!CardListScreen.no_groups) LoadSceneToBg(CardListScreen.bg_maps[1], 2, 64, 5, 78, cells);
    if (SysState.vblank_callback == NULL) SysState.vblank_callback = CopyCardListMaps;
}

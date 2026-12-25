#include "global.h"
#include "game/duel.h"
#include "structs/CardListParams.h"
#include "structs/CardListScreen.h"
#include "structs/SysState.h"

extern const u8 *const card_pile_backgrounds[];
extern const u8 scene_card_list_filters_types[], scene_card_list_filters[];
void CardPileBackgroundLoad(void *map, u32, u32, u32, u32, const void *scene);
void FastClearMemory(void *dst, u32 size);
void CopyCardListMaps(void);

/* loads the background of a card list by what the list is for */
void RenderDuelFieldBackground(void) {
    const u8 *scene;

    switch (CardListParams.purpose) {
        case LIST_SHOWN:
            switch (CardListParams.pile & 15) {
                case EFFECT_LIST_GRAVEYARD:
                    scene = card_pile_backgrounds[2];
                    break;
                case EFFECT_LIST_REMOVED:
                    scene = card_pile_backgrounds[5];
                    break;
                case EFFECT_LIST_FUSION_DECK:
                    scene = card_pile_backgrounds[1];
                    break;
                default:
                    scene = card_pile_backgrounds[0];
                    break;
            }
            break;
        case LIST_CHOOSE_TRIBUTES:
            scene = card_pile_backgrounds[4];
            break;
        case LIST_CHOOSE_MATERIALS:
            scene = card_pile_backgrounds[3];
            break;
        case LIST_PUT_IN_ORDER:
            scene = card_pile_backgrounds[6];
            break;
        case LIST_ADD_COUNTERS:
        case LIST_REMOVE_COUNTERS:
            scene = card_pile_backgrounds[7];
            break;
        default:
            scene = card_pile_backgrounds[0];
            break;
    }
    CardPileBackgroundLoad(&CardListScreen, 3, 0, 1, 0, scene);
    FastClearMemory(CardListScreen.bg_maps[1][2], 128);
    scene = scene_card_list_filters_types;
    if (CardListParams.purpose == LIST_SHOWN && (CardListParams.pile & 15) == EFFECT_LIST_FUSION_DECK)
        scene = scene_card_list_filters;
    if (!CardListScreen.no_groups) CardPileBackgroundLoad(CardListScreen.bg_maps[1], 2, 64, 5, 78, scene);
    if (SysState.vblank_callback == NULL) SysState.vblank_callback = CopyCardListMaps;
}

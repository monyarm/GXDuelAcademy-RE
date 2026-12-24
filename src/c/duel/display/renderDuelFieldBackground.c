#include "global.h"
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

    switch (CardListParams.unk_8_0) {
        case 0:
            switch (CardListParams.unk_8_12 & 15) {
                case 3:
                    scene = card_pile_backgrounds[2];
                    break;
                case 4:
                    scene = card_pile_backgrounds[5];
                    break;
                case 1:
                    scene = card_pile_backgrounds[1];
                    break;
                default:
                    scene = card_pile_backgrounds[0];
                    break;
            }
            break;
        case 5:
            scene = card_pile_backgrounds[4];
            break;
        case 6:
            scene = card_pile_backgrounds[3];
            break;
        case 7:
            scene = card_pile_backgrounds[6];
            break;
        case 8:
        case 9:
            scene = card_pile_backgrounds[7];
            break;
        default:
            scene = card_pile_backgrounds[0];
            break;
    }
    CardPileBackgroundLoad(&CardListScreen, 3, 0, 1, 0, scene);
    FastClearMemory((u8 *)&CardListScreen + 0x880, 128);
    scene = scene_card_list_filters_types;
    if (CardListParams.unk_8_0 == 0 && (CardListParams.unk_8_12 & 15) == 1) scene = scene_card_list_filters;
    if (!CardListScreen.unk_180C_0)
        CardPileBackgroundLoad((u8 *)&CardListScreen + 0x800, 2, 64, 5, 78, scene);
    if (SysState.vblank_callback == NULL) SysState.vblank_callback = CopyCardListMaps;
}

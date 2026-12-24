#include "global.h"
#include "structs/CardListData.h"
#include "structs/CardListScreen.h"

extern const u8 scene_deck_part_marks[];
void CopyDeckEditMap(u16 part);
void CardPileBackgroundLoad(void *map, u32 bank, u32 tile, u32 x, u32 y, const void *scene);

void LoadDeckEditBackground(void) {
    switch (CardListData.unk_E188_11) {
        case 4:
            CopyDeckEditMap(5);
            break;
        case 5:
            break;
        default:
            switch (CardListScreen.unk_180C_1) {
                case 0:
                    CopyDeckEditMap(0);
                    break;
                case 1:
                    if (CardListData.unk_E188_15 == 1) CopyDeckEditMap(2);
                    else CopyDeckEditMap(1);
                    break;
                case 2:
                    CopyDeckEditMap(3);
                    break;
                case 3:
                    CopyDeckEditMap(4);
                    break;
            }
            CardPileBackgroundLoad((u8 *)&CardListScreen + 0x800, 2, 0, 5, 70, scene_deck_part_marks);
            break;
    }
}

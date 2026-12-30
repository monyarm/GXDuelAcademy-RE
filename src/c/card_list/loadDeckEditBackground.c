#include "global.h"
#include "game/scene.h"
#include "structs/CardListData.h"
#include "structs/CardListScreen.h"

extern const u8 scene_deck_part_marks[];
void CopyDeckEditMap(enum CardListView part);

void LoadDeckEditBackground(void) {
    switch (CardListData.screen) {
        case LIST_SCREEN_TRUNK_LIST:
            CopyDeckEditMap(5);
            break;
        case LIST_SCREEN_DUEL:
            break;
        default:
            switch (CardListScreen.view) {
                case LIST_VIEW_FIRST:
                    CopyDeckEditMap(0);
                    break;
                case LIST_VIEW_BOTH:
                    if (CardListData.active_list == 1) CopyDeckEditMap(2);
                    else CopyDeckEditMap(1);
                    break;
                case 2:
                    CopyDeckEditMap(3);
                    break;
                case LIST_VIEW_SMALL_PICTURES:
                    CopyDeckEditMap(4);
                    break;
            }
            LoadSceneToBg((u8 *)CardListScreen.bg_maps[1], 2, 0, 5, 70, scene_deck_part_marks);
            break;
    }
}

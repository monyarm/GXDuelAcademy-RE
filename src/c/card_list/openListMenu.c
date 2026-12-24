#include "global.h"
#include "structs/CardListScreen.h"
#include "game/card_list.h"

void InitListMenu(void);
void DrawListMenuBox(s32);

s32 OpenListMenu(void) {
    switch (CardListScreen.box_step) {
        case 0:
            CardListQueue.box_moving = 1;
            if (!CardListScreen.scroll[0].drawing_names && !CardListScreen.scroll[1].drawing_names) {
                InitListMenu();
                CardListScreen.box_frame = 0;
                CardListScreen.box_step++;
                DrawListMenuBox(0);
            }
            break;
        case 1:
            if (CardListScreen.box_frame > 8) {
                CardListScreen.mode = LIST_MODE_MENU;
                CardListQueue.box_moving = 0;
                CardListScreen.box_step = 0;
                CardListScreen.box_frame = 0;
                return 1;
            }
            DrawListMenuBox(CardListScreen.box_frame++);
            break;
    }
    return 0;
}

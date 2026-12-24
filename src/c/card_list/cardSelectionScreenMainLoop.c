#include "global.h"
#include "structs/CardListData.h"
#include "structs/CardListScreen.h"
#include "game/card_list.h"
void F_080B5AA0(void);
void F_080B05BC(void);
void HandleDeckListKeys(void);
u16 RunDeckListCommands(void);
void RunListNameDrawing(void);
void F_080B002C(void);
void DuelUiWithCardDisplay(void);
void DrawCardListSprites(void);
void SaveEditedDeck(void);
void SaveSideDecking(void);

/* 1 when it closes */
s32 CardSelectionScreenMainLoop(void) {
    u16 done;

    if (CardListQueue.menu_open) {
        F_080B5AA0();
        return 0;
    }
    if (CardListScreen.text_box_shown) F_080B05BC();
    HandleDeckListKeys();
    done = RunDeckListCommands();
    RunListNameDrawing();
    F_080B002C();
    DuelUiWithCardDisplay();
    DrawCardListSprites();
    if (done) {
        CardListScreen.rows_blended = 0;
        REG_DISPCNT &= ~DISPCNT_BG0;
        switch (CardListData.screen) {
            case LIST_SCREEN_DECK_EDITOR:
                SaveEditedDeck();
                break;
            case LIST_SCREEN_SIDE_DECK_EDITOR:
                SaveSideDecking();
                break;
        }
    }
    return done;
}

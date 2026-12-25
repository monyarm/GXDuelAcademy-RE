#include "global.h"
#include "structs/CardListData.h"
#include "structs/CardListScreen.h"
#include "game/card_list.h"
void RunListDialog(void);
void RunCardListTextBox(void);
void HandleDeckListKeys(void);
u16 RunDeckListCommands(void);
void RunListNameDrawing(void);
void ScrollLongName(void);
void MoveFlyingCard(void);
void DrawCardListSprites(void);
void SaveEditedDeck(void);
void SaveSideDecking(void);

/* 1 when it closes */
s32 RunDeckListFrame(void) {
    u16 done;

    if (CardListQueue.dialog_open) {
        RunListDialog();
        return 0;
    }
    if (CardListScreen.text_box_shown) RunCardListTextBox();
    HandleDeckListKeys();
    done = RunDeckListCommands();
    RunListNameDrawing();
    ScrollLongName();
    MoveFlyingCard();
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

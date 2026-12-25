#include "global.h"
#include "game/card_list.h"
#include "structs/Tutorial.h"

void RunListDialog(void);
s32 RunTutorialText(void);
void RunTutorialStep(void);
u16 RunDeckListCommands(void);
void RunListNameDrawing(void);
void ScrollLongName(void);
void MoveFlyingCard(void);
void DrawCardListSprites(void);

s32 RunTutorialDeckListFrame(void) {
    u16 done = 0;

    if (CardListQueue.dialog_open) {
        RunListDialog();
        return 0;
    }
    if (Tutorial.running) {
        if (RunTutorialText()) Tutorial.running = 0;
    } else {
        if (CardListQueue.first == CardListQueue.end) RunTutorialStep();
        done = RunDeckListCommands();
    }
    RunListNameDrawing();
    ScrollLongName();
    MoveFlyingCard();
    DrawCardListSprites();
    return done;
}

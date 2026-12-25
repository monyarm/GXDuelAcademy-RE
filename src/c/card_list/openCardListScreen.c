#include "global.h"
#include "game/bg.h"
#include "game/card_list.h"
#include "structs/Tutorial.h"

u32 InitCardListScreen(u32 type, u32 a1, void *a2, u32 a3);
void RunListDialog(void);
s32 RunTutorialText(void);
void RunTutorialStep(void);
u16 RunDuelListCommands(void);
void RunListNameDrawing(void);
void ScrollLongName(void);
void DrawCardListSprites(void);
void DrawEntryMarks(void);

/* the deck editor's (0) forgets the tutorial */
u32 OpenCardListScreen(u16 type, u16 a1, void *a2, u16 a3) {
    if (type == 0) FastClearMemory(&Tutorial, sizeof Tutorial);
    return InitCardListScreen(type, a1, a2, a3);
}

/* like RunTutorialDeckListFrame; nothing calls it */
s32 RunDuelListFrame(void) {
    u16 result = 0;

    if (CardListQueue.dialog_open) {
        RunListDialog();
        return 0;
    }
    if (Tutorial.running) {
        if (RunTutorialText()) Tutorial.running = 0;
    } else {
        RunTutorialStep();
        result = RunDuelListCommands();
    }
    RunListNameDrawing();
    ScrollLongName();
    DrawCardListSprites();
    DrawEntryMarks();
    return result;
}

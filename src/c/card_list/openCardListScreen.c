#include "global.h"
#include "game/bg.h"
#include "game/card_list.h"
#include "structs/Tutorial.h"

u32 InitCardListScreen(u32 type, u32 required, void *chosen, u32 kind);
void RunListDialog(void);
s32 RunTutorialText(void);
void RunTutorialStep(void);
u16 RunDuelListCommands(void);
void RunListNameDrawing(void);
void ScrollLongName(void);
void DrawCardListSprites(void);
void DrawEntryMarks(void);

/* the deck editor's (0) forgets the tutorial */
u32 OpenCardListScreen(u16 type, u16 required, void *chosen, u16 kind) {
    if (type == 0) FastClearMemory(&Tutorial, sizeof Tutorial);
    return InitCardListScreen(type, required, chosen, kind);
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

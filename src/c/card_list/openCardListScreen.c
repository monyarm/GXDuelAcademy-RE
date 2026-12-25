#include "global.h"
#include "game/bg.h"
#include "game/card_list.h"
#include "structs/Tutorial.h"

u32 InitCardListScreen(u32 type, u32 a1, void *a2, u32 a3);
void RunListDialog(void);
s32 F_080BACC0(void);
void F_080BB228(void);
u16 RunDuelListCommands(void);
void RunListNameDrawing(void);
void F_080B002C(void);
void DrawCardListSprites(void);
void DrawEntryMarks(void);

/* the deck editor's (0) forgets the tutorial */
u32 OpenCardListScreen(u16 type, u16 a1, void *a2, u16 a3) {
    if (type == 0) FastClearMemory(&Tutorial, sizeof Tutorial);
    return InitCardListScreen(type, a1, a2, a3);
}

/* one frame of the deck editor's card list, or of the tutorial running over it */
s32 RunDeckEditorFrame(void) {
    u16 result = 0;

    if (CardListQueue.dialog_open) {
        RunListDialog();
        return 0;
    }
    if (Tutorial.running) {
        if (F_080BACC0()) Tutorial.running = 0;
    } else {
        F_080BB228();
        result = RunDuelListCommands();
    }
    RunListNameDrawing();
    F_080B002C();
    DrawCardListSprites();
    DrawEntryMarks();
    return result;
}

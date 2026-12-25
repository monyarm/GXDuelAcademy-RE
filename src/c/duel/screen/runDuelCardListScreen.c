#include "global.h"
#include "game/card_list.h"
#include "game/textbox.h"
#include "structs/CardListParams.h"
#include "structs/CardListScreen.h"

u16 RunDuelListCommands(void);
u16 RunDuelCardListScreen(void) {
    u32 result;

    if (CardListQueue.dialog_open) {
        RunListDialog();
        return 0;
    }
    if (CardListScreen.text_box_shown && RunTextBox(0)) {
        CardListScreen.text_box_shown = 0;
        LoadDuelUiGraphics080ad728();
        LoadCardInfoSprites();
    }
    HandleDuelListKeys();
    result = RunDuelListCommands();
    if (result) {
        CardListScreen.rows_blended = 0;
        REG_DISPCNT &= ~0x100;
    }
    RunListNameDrawing();
    F_080B002C();
    DrawDuelCardListSprites();
    if (CardListParams.marks_changed) {
        CardListParams.marks_changed = 0;
        DrawEntryMarks();
    }
    return result;
}

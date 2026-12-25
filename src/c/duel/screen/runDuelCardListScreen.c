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
        LoadCardListSprites();
        LoadCardInfoSprites();
    }
    HandleDuelListKeys();
    result = RunDuelListCommands();
    if (result) {
        CardListScreen.rows_blended = 0;
        REG_DISPCNT &= ~0x100;
    }
    RunListNameDrawing();
    ScrollLongName();
    DrawDuelCardListSprites();
    if (CardListParams.marks_changed) {
        CardListParams.marks_changed = 0;
        DrawEntryMarks();
    }
    return result;
}

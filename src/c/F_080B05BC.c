#include "global.h"
#include "game/textbox.h"
#include "structs/CardListScreen.h"
void F_080B05BC(void) {
    if (!CardListScreen.unk_1804_0 && !CardListScreen.unk_1808_0 &&
        *(u16 *)((u8 *)&CardListScreen + 0x18DE) <= 1 && RunTextBox(0)) {
        CardListScreen.text_box_shown = 0;
        LoadDuelUiGraphics080ad728();
    }
}

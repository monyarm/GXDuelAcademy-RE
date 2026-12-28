#include "global.h"
#include "structs/TextBox.h"
#include "game/textbox.h"
#include "strings/system_string.h"
#include "structs/ScreenWork.h"

extern struct TextBox NameEntryTextBox;
extern u8 NameEntryCanvas[];

void ShowReturnUnchangedBox(void) {
    InitTextBox(&NameEntryTextBox, NameEntryCanvas, 0x220, 15, TEXT_BOX_LARGE_FONT);
    ShowTextBoxFitted(TEXT_BOX_SIZE(20, 10), 0, str_return_to_original_screen_without_changi);
    NAME_ENTRY_SCREEN->text_box_shown = 1;
}

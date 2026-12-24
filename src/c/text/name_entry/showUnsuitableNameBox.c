#include "global.h"
#include "structs/TextBox.h"
#include "game/textbox.h"
#include "strings/system_string.h"
#include "structs/ScreenWork.h"

extern struct TextBox NameEntryTextBox;
extern u8 NameEntryCanvas[];

void ShowUnsuitableNameBox(void) {
    InitTextBox(&NameEntryTextBox, NameEntryCanvas, 0x220, 15, TEXT_BOX_LARGE_FONT);
    ShowTextBoxFitted(TEXT_BOX_SIZE(20, 10), 0, str_there_are_words_unsuitable_in_a_name);
    ScreenWork.text_box_open = 1;
}

#include "global.h"
#include "structs/TextBox.h"
#include "game/textbox.h"
#include "strings/system_string.h"
#include "structs/ScreenWork.h"

extern struct TextBox UnkRam_0202B530;
extern u8 UnkRam_0202B560[];

void F_080A8530(void) {
    InitTextBox(&UnkRam_0202B530, UnkRam_0202B560, 0x220, 15, TEXT_BOX_LARGE_FONT);
    ShowTextBoxFitted(TEXT_BOX_SIZE(20, 10), 0, str_return_to_original_screen_without_changi);
    ScreenWork.unk_0_15 = 1;
}

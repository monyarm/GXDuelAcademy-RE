#include "global.h"
#include "structs/TextBox.h"
#include "structs/TextState.h"
#include "game/textbox.h"
#include "structs/ScreenWork.h"

struct Work
{
    u8 unk_0[16];
    u8 message:4;
    u8 unk_10_4:1;
    u8 box_shown:1;
    u8 unk_10_6:2;
    u8 unk_11_0:4;
    u8 unk_11_4:4;
};
#define WORK ((struct Work *)&ScreenWork)

extern struct TextBox PasswordTextBox;
extern u8 UnkRam_0202B540[];
extern const char *const password_messages[];

void ShowPasswordMessage(void) {
    const char *text = password_messages[WORK->message];

    InitTextBox(&PasswordTextBox, UnkRam_0202B540, 0x2C0, 15, TEXT_BOX_LARGE_FONT);
    ShowTextBoxFitted(TEXT_BOX_SIZE(20, 10), 0, text);
    WORK->box_shown = 1;
    WORK->unk_11_0 = 2;
}

#include "global.h"
#include "structs/TextBox.h"
#include "structs/TextState.h"
#include "game/textbox.h"
#include "structs/ScreenWork.h"

extern struct TextBox PasswordTextBox;
extern u8 PasswordTextCanvas[];
extern const char *const password_messages[];

void ShowPasswordMessage(void) {
    const char *text = password_messages[PASSWORD_SCREEN->message];

    InitTextBox(&PasswordTextBox, PasswordTextCanvas, 0x2C0, 15, TEXT_BOX_LARGE_FONT);
    ShowTextBoxFitted(TEXT_BOX_SIZE(20, 10), 0, text);
    PASSWORD_SCREEN->box_shown = 1;
    PASSWORD_SCREEN->box = PASSWORD_BOX_MESSAGE;
}

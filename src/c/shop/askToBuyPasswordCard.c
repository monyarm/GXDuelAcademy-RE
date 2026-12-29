#include "global.h"
#include "structs/TextBox.h"
#include "game/textbox.h"
#include "strings/system_string.h"
#include "structs/OptionPicker.h"
#include "structs/ScreenWork.h"
#include "structs/TextState.h"

extern struct TextBox PasswordTextBox;
extern struct OptionPicker PasswordPicker;
extern u8 PasswordTextCanvas[];
extern const char *const password_messages[];
void ReplaceNumberInTemplate(char *out, const char *template, u32 number);
void InitOptionPicker(struct OptionPicker *picker, void *canvas, u32 tile, u32 palette, u32 width,
                      enum OptionPickerFlag flags);
void SetPickerOptions(u32 count, u32 option, const char *const *texts, const void *const *icons, u32 x,
                      u32 y);

void AskToBuyPasswordCard(void) {
    char text[0x800];

    ReplaceNumberInTemplate(text, str_you_need_6_d_7_dp_to_acquire_this_card_w, PASSWORD_SCREEN->price);
    InitTextBox(&PasswordTextBox, PasswordTextCanvas, 0x2C0, 15, 6);
    ShowTextBoxFitted(TEXT_BOX_SIZE(20, 10), 0, text);
    InitOptionPicker(&PasswordPicker, PasswordTextCanvas, 0x280, 14, 22, OPTION_PICKER_MOSAIC);
    SetPickerOptions(3, 0, &password_messages[PASSWORD_OPTIONS], NULL, 120, 128);
    PASSWORD_SCREEN->picker_shown = 0;
    PASSWORD_SCREEN->box_shown = 1;
    PASSWORD_SCREEN->box = PASSWORD_BOX_BUY;
}

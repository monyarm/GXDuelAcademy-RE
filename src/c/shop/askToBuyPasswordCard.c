#include "global.h"
#include "structs/TextBox.h"
#include "game/textbox.h"
#include "strings/system_string.h"
#include "structs/OptionPicker.h"
#include "structs/ScreenWork.h"
#include "structs/TextState.h"

struct Work
{
    u8 unk_0[12];
    u32 cost;
    u8 message:4;
    u8 unk_10_4:1;
    u8 box_shown:1;
    u8 unk_10_6:1;
    u8 unk_10_7:1;
    u8 unk_11_0:4;
    u8 unk_11_4:4;
};
#define WORK ((struct Work *)&ScreenWork)

extern struct TextBox PasswordTextBox;
extern struct OptionPicker UnkRam_0202B4F0;
extern u8 UnkRam_0202B540[];
extern const char *const password_messages[];
void ReplaceNumberInTemplate(char *out, const char *template, u32 number);
void InitOptionPicker(struct OptionPicker *picker, void *canvas, u32 tile, u32 palette, u32 width,
                      u32 height);
void SetPickerOptions(u32 count, u32 option, const char *const *texts, const void *const *icons, u32 x,
                      u32 y);

/* asks whether to buy the password's card for its price */
void AskToBuyPasswordCard(void) {
    char text[0x800];

    ReplaceNumberInTemplate(text, str_you_need_6_d_7_dp_to_acquire_this_card_w, WORK->cost);
    InitTextBox(&PasswordTextBox, UnkRam_0202B540, 0x2C0, 15, 6);
    ShowTextBoxFitted(TEXT_BOX_SIZE(20, 10), 0, text);
    InitOptionPicker(&UnkRam_0202B4F0, UnkRam_0202B540, 0x280, 14, 22, 4);
    SetPickerOptions(3, 0, &password_messages[4], NULL, 120, 128);
    WORK->unk_10_6 = 0;
    WORK->box_shown = 1;
    WORK->unk_11_0 = 1;
}

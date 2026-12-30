#include "global.h"
#include "structs/OptionPicker.h"
#include "structs/SaveData.h"
#include "structs/ScreenWork.h"
#include "structs/SysState.h"
#include "structs/TextBox.h"

s32 RunOptionPicker(void);
s32 GetPickedOption(void);
u16 RunTextBox(u32 close);
void ShowPickerWindow(void);
void HidePickerWindow(void);
void AddCopiesToTrunk(u32 card, u32 count);
void UpdateHeadChecksum(void);

/* runs the password screen's message; the question whether to buy the card has a line of options.
   Returns 1 when it is answered */
s32 RunPasswordMessage(void) {
    u16 step = SysState.text_box->step;
    u16 picked;

    if (PASSWORD_SCREEN->picker_shown) picked = RunOptionPicker();
    else picked = GetPickedOption();
    if (RunTextBox(picked != 0)) {
        HidePickerWindow();
        PASSWORD_SCREEN->picker_shown = 0;
        PASSWORD_SCREEN->box_shown = 0;
        switch (PASSWORD_SCREEN->box) {
            case PASSWORD_BOX_STOP:
                if (picked == 1) return 1;
                break;
            case PASSWORD_BOX_BUY:
                if (picked == 3) {
                    PASSWORD_SCREEN->showing_card = 1;
                    PASSWORD_SCREEN->card_step = 0;
                    return 0;
                }
                if (picked == 1) {
                    SaveData.cards[PASSWORD_SCREEN->card - 1].password_used = 1;
                    AddCopiesToTrunk(PASSWORD_SCREEN->card, 1);
                    SaveData.duel_points -= PASSWORD_SCREEN->price;
                    UpdateHeadChecksum();
                }
                return 1;
            case PASSWORD_BOX_MESSAGE:
                return 1;
        }
    }
    if (PASSWORD_SCREEN->box != PASSWORD_BOX_MESSAGE && step != SysState.text_box->step) {
        switch (step) {
            case 1:
                ShowPickerWindow();
                PASSWORD_SCREEN->picker_shown = 1;
                break;
            case 2:
                HidePickerWindow();
                PASSWORD_SCREEN->picker_shown = 0;
                break;
        }
    }
    return 0;
}

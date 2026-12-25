#include "global.h"
#include "structs/OptionPicker.h"
#include "structs/SaveData.h"
#include "structs/ScreenWork.h"
#include "structs/SysState.h"
#include "structs/TextBox.h"

struct Work
{
    u8 unk_0[10];
    u16 card;
    u32 cost;
    u8 message:4;
    u8 unk_10_4:1;
    u8 box_shown:1;
    u8 picker_shown:1;
    u8 unk_10_7:1;
    u8 unk_11_0:4;
    u8 unk_11_4:4;
    u8 unk_12;
    u8 unk_13_0:4;
    u16 view_step:8 __attribute__((packed));
};
#define WORK ((struct Work *)&ScreenWork)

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

    if (WORK->picker_shown) picked = RunOptionPicker();
    else picked = GetPickedOption();
    if (RunTextBox(picked != 0)) {
        HidePickerWindow();
        WORK->picker_shown = 0;
        WORK->box_shown = 0;
        switch (WORK->unk_11_0) {
            case 0:
                if (picked == 1) return 1;
                break;
            case 1:
                if (picked == 3) {
                    WORK->unk_10_4 = 1;
                    WORK->view_step = 0;
                    return 0;
                }
                if (picked == 1) {
                    SaveData.cards[WORK->card - 1].unk_4_2 = 1;
                    AddCopiesToTrunk(WORK->card, 1);
                    SaveData.duel_points -= WORK->cost;
                    UpdateHeadChecksum();
                }
                return 1;
            case 2:
                return 1;
        }
    }
    if (WORK->unk_11_0 != 2 && step != SysState.text_box->step) {
        switch (step) {
            case 1:
                ShowPickerWindow();
                WORK->picker_shown = 1;
                break;
            case 2:
                HidePickerWindow();
                WORK->picker_shown = 0;
                break;
        }
    }
    return 0;
}

#include "global.h"
#include "game/pda.h"
#include "game/textbox.h"
#include "strings/system_string.h"
#include "structs/OptionPicker.h"
#include "structs/SysState.h"
#include "structs/TextBox.h"

extern u8 PdaTextCanvas[];
extern struct TextBox PdaTextBox;
extern struct OptionPicker PdaPicker;
void InitOptionPicker(struct OptionPicker *picker, void *canvas, u32 tile, u32 palette, u32 width,
                      enum OptionPickerFlag flags);
void PickYesOrNo(u16 no, u32 x, u32 y);
u16 RunOptionPicker(void);
u16 GetPickedOption(void);
void HidePickerWindow(void);
void ShowPickerWindow(void);
s32 SaveGame(void);

enum SavePageStep
{
    SAVE_PAGE_MENU_LEAVES,
    SAVE_PAGE_ASK,
    SAVE_PAGE_BOX_COMES,
    SAVE_PAGE_CHOOSE,
    SAVE_PAGE_CHOSEN,
    SAVE_PAGE_SAVED,
    SAVE_PAGE_SAVE,
    SAVE_PAGE_UNUSED,
    SAVE_PAGE_NOT_SAVED,
};

#define SAVING_FRAMES 60 /* the message is shown this long before the save is written */

#define SHOW_BOX(text)                                                                    \
    InitTextBox(&PdaTextBox, PdaTextCanvas, 128, 1, TEXT_BOX_LARGE_FONT | TEXT_BOX_WAIT); \
    ShowTextBoxFitted(TEXT_BOX_SIZE(20, 10), 0, text)

/* asks whether to save, then saves */
void RunPdaSavePage(void) {
    u16 picked;
    u32 close, frames;

    switch (PdaScreen.page_step) {
        case SAVE_PAGE_MENU_LEAVES:
            if (DrawPdaMenu()) PdaScreen.page_step = SAVE_PAGE_ASK;
            break;
        case SAVE_PAGE_ASK:
            SHOW_BOX(str_save_game_data_ok);
            InitOptionPicker(&PdaPicker, PdaTextCanvas, 64, 2, 22, OPTION_PICKER_CANCEL);
            PickYesOrNo(1, 120, 128);
            PdaScreen.page_step = SAVE_PAGE_BOX_COMES;
            break;
        case SAVE_PAGE_BOX_COMES:
            RunTextBox(0);
            if (SysState.text_box->step > TEXT_BOX_SLIDE_IN) {
                ShowPickerWindow();
                PdaScreen.page_step = SAVE_PAGE_CHOOSE;
            }
            break;
        case SAVE_PAGE_CHOOSE:
            if (RunOptionPicker()) {
                RunTextBox(1);
                PdaScreen.page_step = SAVE_PAGE_CHOSEN;
                HidePickerWindow();
            } else {
                RunTextBox(0);
            }
            break;
        case SAVE_PAGE_CHOSEN:
            picked = GetPickedOption();
            if (RunTextBox(1)) {
                PdaScreen.page_step = SAVE_PAGE_NOT_SAVED;
                if (picked == 1) {
                    SHOW_BOX(str_saving_data_now);
                    PdaScreen.page_step = SAVE_PAGE_SAVE;
                    PdaScreen.substep = 0;
                }
            }
            break;
        case SAVE_PAGE_SAVE:
            close = 1;
            frames = PdaScreen.substep;
            if (frames < SAVING_FRAMES) {
                PdaScreen.substep = frames + 1;
                frames = PdaScreen.substep;
                if (frames == SAVING_FRAMES) SaveGame();
                close = 0;
            }
            if (RunTextBox(close)) {
                PdaScreen.page_step = SAVE_PAGE_SAVED;
                PdaScreen.substep = 0;
            }
            break;
        case SAVE_PAGE_SAVED:
        case SAVE_PAGE_NOT_SAVED:
            CLOSE_PDA_PAGE();
            break;
        case SAVE_PAGE_UNUSED:
            break;
    }
}

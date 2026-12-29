#include "global.h"
#include "structs/TextBox.h"
#include "game/card_list.h"
#include "game/textbox.h"
#include "strings/system_string.h"
#include "structs/CardListScreen.h"
#include "structs/OptionPicker.h"
#include "structs/SaveData.h"
#include "structs/ScreenWork.h"
#include "structs/SysState.h"

extern struct TextBox CardListTextBox;
extern struct OptionPicker CardListPicker;
u32 FormatNumberedText(char *out, const char *text, u16 number, u16 width);
void InitOptionPicker(struct OptionPicker *picker, void *canvas, u32 tile, u32 palette, u32 width,
                      enum OptionPickerFlag flags);
void SetPickerOptions(u32 count, u32 option, const char *const *texts, const void *const *icons, u32 x,
                      u32 y);
void PickYesOrNo(u16 no, u32 x, u32 y);
s32 RunOptionPicker(void);
s32 GetPickedOption(void);
void HidePickerWindow(void);
void ShowPickerWindow(void);
void CopySavedDeck(s32 to, s32 from);

void AskCopyDeck(void) {
    u16 picked, step, cards;
    u16 close = 0;
    u16 count = 0;
    s32 i;

    switch (CardListScreen.box_step) {
        case 0:
            for (i = 0; i < 8; i++) {
                char *name;

                if (i == CardListScreen.deck || i == 7) continue;
                name = CardListScreen.deck_names[count];
                FormatNumberedText(name, SaveData.decks[i].name, i + 1, 8);
                CardListScreen.deck_choices[count] = name;
                count++;
            }
            InitTextBox(&CardListTextBox, &ScreenWork, 0x120, 5, TEXT_BOX_LARGE_FONT | TEXT_BOX_WAIT);
            ShowTextBoxFitted(TEXT_BOX_SIZE(20, 10), 0, str_where_will_you_copy_the_deck);
            InitOptionPicker(&CardListPicker, &ScreenWork, 0x220, 6, 22,
                             OPTION_PICKER_CANCEL | OPTION_PICKER_MOSAIC);
            SetPickerOptions(count, 0, CardListScreen.deck_choices, NULL, 120, 128);
            CardListScreen.option_picker_shown = 0;
            CardListScreen.box_step = 1;
            break;
        case 1:
            if (CardListScreen.option_picker_shown) picked = RunOptionPicker();
            else picked = GetPickedOption();
            step = SysState.text_box->step;
            close = picked != 0;
            if (RunTextBox(close)) {
                CardListScreen.copy_to = picked - 1;
                if (CardListScreen.copy_to >= CardListScreen.deck) CardListScreen.copy_to++;
                if (CardListScreen.copy_to > 6u) {
                    HidePickerWindow();
                    CardListScreen.box_step = 0;
                    CardListScreen.mode = LIST_MODE_DECKS;
                    SET_LIST_DIALOG_OPEN(0);
                    break;
                }
                cards = SaveData.decks[CardListScreen.copy_to].main_count +
                        SaveData.decks[CardListScreen.copy_to].side_count +
                        SaveData.decks[CardListScreen.copy_to].fusion_count;
                if (cards != 0) {
                    InitTextBox(&CardListTextBox, &ScreenWork, 0x120, 5, TEXT_BOX_LARGE_FONT | TEXT_BOX_WAIT);
                    ShowTextBoxFitted(TEXT_BOX_SIZE(20, 10), 0, str_the_deck_will_be_overwritten_ok);
                    InitOptionPicker(&CardListPicker, &ScreenWork, 0x220, 6, 22, OPTION_PICKER_CANCEL);
                    PickYesOrNo(1, 120, 128);
                    CardListScreen.box_step = 2;
                } else {
                    HidePickerWindow();
                    CardListScreen.box_step = 4;
                }
            }
            SHOW_PICKER_WITH_BOX(step);
            break;
        case 2:
            if (CardListScreen.option_picker_shown) picked = RunOptionPicker();
            else picked = GetPickedOption();
            step = SysState.text_box->step;
            close = picked != 0;
            if (RunTextBox(close)) {
                HidePickerWindow();
                if (picked == 1) {
                    CardListScreen.box_step = 4;
                } else {
                    CardListScreen.box_step = 0;
                    CardListScreen.mode = LIST_MODE_DECKS;
                    SET_LIST_DIALOG_OPEN(0);
                }
            }
            SHOW_PICKER_WITH_BOX(step);
            break;
        case 4:
            CopySavedDeck(CardListScreen.copy_to, CardListScreen.deck);
            CardListScreen.box_step = 0;
            CardListScreen.mode = LIST_MODE_DECKS;
            SET_LIST_DIALOG_OPEN(0);
            break;
    }
}

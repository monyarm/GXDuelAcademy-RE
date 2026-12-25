#include "global.h"
#include "structs/TextBox.h"
#include "game/card_list.h"
#include "game/textbox.h"
#include "strings/system_string.h"
#include "structs/CardListScreen.h"
#include "structs/OptionPicker.h"
#include "structs/ScreenWork.h"
#include "structs/SysState.h"

extern struct TextBox CardListTextBox;
extern struct OptionPicker UnkRam_0203B4D0;
void InitOptionPicker(struct OptionPicker *picker, void *canvas, u32 tile, u32 palette, u32 width, u32 flags);
void PickYesOrNo(u16 no, u32 x, u32 y);
s32 RunOptionPicker(void);
s32 GetPickedOption(void);
void DisablePdaWindow(void);
void EnablePdaWindow(void);
void ClearSavedDeck(s32 deck);
void ClearSavedDeckName(u32 deck);
void FillListWithEditedDeck(u32 list, u32 deck);
void CountListedCards(void);
void DrawSecondListPictures(void);
void ShowSecondListNames(void);

void AskEraseDeck(void) {
    switch (CardListScreen.box_step) {
        case 0:
            InitTextBox(&CardListTextBox, &ScreenWork, 0x120, 5, TEXT_BOX_LARGE_FONT | TEXT_BOX_WAIT);
            ShowTextBoxFitted(TEXT_BOX_SIZE(20, 10), 0, str_this_deck_will_be_erased_ok);
            InitOptionPicker(&UnkRam_0203B4D0, &ScreenWork, 0x220, 6, 22, 2);
            PickYesOrNo(1, 120, 128);
            CardListScreen.option_picker_shown = 0;
            CardListScreen.box_step = 2;
            break;
        case 2: {
            u16 picked = CardListScreen.option_picker_shown ? RunOptionPicker() : GetPickedOption();
            u16 step = SysState.text_box->step;

            if (RunTextBox(picked != 0)) {
                DisablePdaWindow();
                if (picked == 1) {
                    ClearSavedDeck(CardListScreen.deck);
                    ClearSavedDeckName(CardListScreen.deck);
                    FillListWithEditedDeck(1, CardListScreen.deck);
                    CountListedCards();
                    if (CardListScreen.scroll[1].as_pictures) DrawSecondListPictures();
                    else ShowSecondListNames();
                }
                CardListScreen.box_step = 0;
                CardListScreen.mode = LIST_MODE_DECKS;
                CardListQueue.menu_open = 0;
                CardListQueue.end = 0;
                CardListQueue.first = 0;
            }
            if (step != SysState.text_box->step) {
                switch (step) {
                    case TEXT_BOX_SLIDE_IN:
                        EnablePdaWindow();
                        CardListScreen.option_picker_shown = 1;
                        break;
                    case TEXT_BOX_SHOWN:
                        DisablePdaWindow();
                        CardListScreen.option_picker_shown = 0;
                        break;
                }
            }
            break;
        }
    }
}

#include "global.h"
#include "structs/TextBox.h"
#include "game/card.h"
#include "game/card_list.h"
#include "game/textbox.h"
#include "strings/system_string.h"
#include "structs/CardListData.h"
#include "structs/CardListScreen.h"
#include "structs/OptionPicker.h"
#include "structs/RelatedCards.h"
#include "structs/ScreenWork.h"

extern struct TextBox CardListTextBox;
extern struct OptionPicker CardListPicker;
void InitOptionPicker(struct OptionPicker *picker, void *canvas, u32 tile, u32 palette, u32 width,
                      enum OptionPickerFlag flags);
void SetPickerOptions(u32 count, u32 option, const char *const *texts, const void *const *icons, u32 x,
                      u32 y);
s32 RunOptionPicker(void);
u16 FindCardInList(u32 list, u32 card);
void DrawChosenCardInfo(struct CardListEntry *entry);
void DrawChosenCardCounts(u32 list, u32 entry);
void LoadChosenCardPicture(struct CardListEntry *entry);
void SetCardMotion(enum CardMotion motion);
void MoveCardToOtherList(u32 side, u32 to, u32 card);

static inline u32 OtherList(u16 list) {
    return (list + 1) % 2;
}

void ChooseRelatedCard(void) {
    struct RelatedCards *related = CardListScreen.related;
    u16 whose = CardListScreen.related_card;
    u32 one = 1; /* a variable, or the code differs */
    u32 side = RELATED_CARD_SIDE(whose);
    u32 to = whose >> 12 & one;
    u16 card = RELATED_CARD_NUMBER(CardListScreen.related_card);
    u16 picked = 0;
    u16 place;
    u32 from;
    struct CardListEntry *entry;

    switch (CardListScreen.box_step) {
        case 0:
            InitTextBox(&CardListTextBox, &ScreenWork, 0x120, 5, TEXT_BOX_LARGE_FONT);
            ShowTextBoxFitted(TEXT_BOX_SIZE(20, 10), 0, str_select_related_cards);
            InitOptionPicker(&CardListPicker, &ScreenWork, 0x220, 6, 26, 0);
            SetPickerOptions(CardListScreen.related_count, 0, NULL, NULL, 120, 112);
            CardListScreen.related_index = 0;
            CardListScreen.box_step = 2;
            break;
        case 2:
            picked = RunOptionPicker();
            if (RunTextBox(picked != 0)) {
                CardListScreen.related_index = CardListScreen.related_indices[picked - 1];
                from = OtherList(to);
                place = FindCardInList(from, card);
                entry = &CardListData.lists[from].entries[place];
                DrawChosenCardInfo(entry);
                DrawChosenCardCounts(CardListData.active_list, place);
                LoadChosenCardPicture(entry);
                SetCardMotion(CARD_MOTION_COVER);
                MoveCardToOtherList(side, to, card);
                CardListScreen.box_step = 0;
                CardListScreen.mode = LIST_MODE_CARDS;
                SET_LIST_DIALOG_OPEN(0);
            } else if (CardListPicker.option + 1 != CardListScreen.related_index) {
                card = CardIdToNumber(related->cards[CardListScreen.related_indices[CardListPicker.option]]);
                from = OtherList(to);
                place = FindCardInList(from, card);
                entry = &CardListData.lists[from].entries[place];
                DrawChosenCardInfo(entry);
                DrawChosenCardCounts(CardListData.active_list, place);
                LoadChosenCardPicture(entry);
                if (CardListPicker.option + 1 < CardListScreen.related_index)
                    SetCardMotion(CARD_MOTION_COVER);
                else SetCardMotion(CARD_MOTION_UNCOVER);
                CardListScreen.related_index = CardListPicker.option + 1;
            }
            break;
    }
}

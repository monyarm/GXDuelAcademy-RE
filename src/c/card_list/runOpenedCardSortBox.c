#include "global.h"
#include "audio_ids.h"
#include "structs/CardListData.h"
#include "structs/CardListScreen.h"
#include "structs/PackOpening.h"
#include "structs/SysState.h"

void PlaySfx(enum Sound);
void OpenCardListSortBox(void);
void DrawSortOrderBox(u32 width);
void DrawOpenSortBox(void);
u32 GetPreviousSortOrder(void);
u32 GetNextSortOrder(void);
void LoadListButton(u32 kind, u32 button);
void SortShownList(u32 order, u32 descending);
void DrawCountOfRow(u32 row);
void DarkenOtherRows(void);

#define SORT_BUTTON 3
#define BOX_WIDTH   8

/* the box in which the opened cards' order is chosen: A or R sorts, L in the other direction, B leaves it */
void RunOpenedCardSortBox(void) {
    switch (CardListScreen.box_step) {
        case 0:
            OpenCardListSortBox();
            CardListScreen.box_frame = 0;
            CardListScreen.box_step = 1;
            DrawSortOrderBox(0);
            break;
        case 1:
            if (CardListScreen.box_frame > (u32)BOX_WIDTH) {
                CardListScreen.box_step = 2;
                CardListScreen.box_frame = 0;
                DrawOpenSortBox();
            } else DrawSortOrderBox(CardListScreen.box_frame++);
            break;
        case 2:
            if (SysState.keys_pressed & KEY_LEFT) {
                CardListScreen.box_choice = GetPreviousSortOrder();
                LoadListButton(SORT_BUTTON, CardListScreen.box_choice);
                PlaySfx(SOUND_CURSOR);
            }
            if (SysState.keys_pressed & KEY_RIGHT) {
                CardListScreen.box_choice = GetNextSortOrder();
                LoadListButton(SORT_BUTTON, CardListScreen.box_choice);
                PlaySfx(SOUND_CURSOR);
            }
            if (SysState.keys_pressed & (KEY_A | KEY_R)) {
                PackOpening.box_choice = CardListScreen.box_choice;
                PackOpening.sort_descending = 0;
                CardListScreen.box_frame = 0;
                CardListScreen.box_step = 3;
            } else if (SysState.keys_pressed & KEY_L) {
                PackOpening.box_choice = CardListScreen.box_choice;
                PackOpening.sort_descending = 1;
                CardListScreen.box_frame = 0;
                CardListScreen.box_step = 3;
            } else if (SysState.keys_pressed & KEY_B) {
                PackOpening.box_choice = SORT_CANCELLED;
                CardListScreen.box_frame = 0;
                CardListScreen.box_step = 3;
            }
            DrawOpenSortBox();
            break;
        case 3:
            if (CardListScreen.box_frame > (u32)BOX_WIDTH) {
                CardListScreen.box_frame = 0;
                CardListScreen.box_step = 4;
            } else {
                DrawSortOrderBox(BOX_WIDTH - CardListScreen.box_frame);
                CardListScreen.box_frame++;
            }
            break;
        case 4:
            if (PackOpening.box_choice >= (u32)SORT_CANCELLED) {
                PackOpening.mode = LIST_MODE_MENU;
                PlaySfx(SOUND_CANCEL);
            } else {
                SortShownList(CardListScreen.box_choice, PackOpening.sort_descending);
                DrawCountOfRow(CardListData.lists[0].chosen);
                DarkenOtherRows();
                PackOpening.mode = LIST_MODE_CARDS;
                PlaySfx(SOUND_CONFIRM);
            }
            CardListScreen.box_step = 0;
            break;
    }
}

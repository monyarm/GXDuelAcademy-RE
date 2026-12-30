#include "global.h"
#include "audio_ids.h"
#include "structs/CardListData.h"
#include "structs/CardListScreen.h"
#include "structs/PackOpening.h"
#include "structs/SysState.h"

void PlaySfx(enum Sound);
void InitOpenedCardMenu(void);
void DrawListMenuBox(u32 width);
void DrawListMenu(void);
u32 GetPreviousShownMenuEntry(void);
u32 GetNextShownMenuEntry(void);
void LoadListButton(u32 kind, u32 button);
void StartChoosingGroup(void);
void SetCardMotion(enum CardMotion);

#define MENU_BUTTON 1
#define BOX_WIDTH   8

/* the menu of the opened cards' list; 1 when the player leaves the list */
s32 RunOpenedCardMenu(void) {
    switch (CardListScreen.box_step) {
        case 0:
            InitOpenedCardMenu();
            CardListScreen.box_frame = 0;
            CardListScreen.box_step = 1;
            break;
        case 1:
            if (CardListScreen.box_frame > (u32)BOX_WIDTH) {
                CardListScreen.box_step = 2;
                CardListScreen.box_frame = 0;
                DrawListMenu();
            } else DrawListMenuBox(CardListScreen.box_frame++);
            break;
        case 2:
            if (SysState.keys_pressed & KEY_LEFT) {
                CardListScreen.menu_entry = GetPreviousShownMenuEntry();
                LoadListButton(MENU_BUTTON, CardListScreen.menu_entry);
                PlaySfx(SOUND_CURSOR);
            }
            if (SysState.keys_pressed & KEY_RIGHT) {
                CardListScreen.menu_entry = GetNextShownMenuEntry();
                LoadListButton(MENU_BUTTON, CardListScreen.menu_entry);
                PlaySfx(SOUND_CURSOR);
            }
            if (SysState.keys_pressed & KEY_A) {
                PackOpening.box_choice = CardListScreen.menu_entry;
                CardListScreen.box_frame = 0;
                CardListScreen.box_step = 3;
            } else if (SysState.keys_pressed & KEY_B) {
                PackOpening.box_choice = MENU_CANCELLED;
                CardListScreen.box_frame = 0;
                CardListScreen.box_step = 3;
            }
            DrawListMenu();
            break;
        case 3:
            if (CardListScreen.box_frame > (u32)BOX_WIDTH) {
                CardListScreen.box_frame = 0;
                CardListScreen.box_step = 4;
            } else {
                DrawListMenuBox(BOX_WIDTH - CardListScreen.box_frame);
                CardListScreen.box_frame++;
            }
            break;
        case 4:
            CardListScreen.box_step = 0;
            switch (PackOpening.box_choice) {
                case LIST_MENU_SORT:
                    PackOpening.mode = LIST_MODE_SORT_BOX;
                    PackOpening.card_action_step = 0;
                    PlaySfx(SOUND_CONFIRM);
                    break;
                case LIST_MENU_GROUPS:
                    StartChoosingGroup();
                    PackOpening.mode = LIST_MODE_GROUPS;
                    PlaySfx(SOUND_CONFIRM);
                    break;
                case LIST_MENU_CARD_SETTINGS:
                    PackOpening.mode = LIST_MODE_CARD_SETTINGS;
                    PackOpening.card_action_step = 0;
                    SetCardMotion(CARD_MOTION_LEAVE);
                    PlaySfx(SOUND_CONFIRM);
                    break;
                case LIST_MENU_LEAVE:
                    PlaySfx(SOUND_CANCEL);
                    return 1;
                default:
                    if (CardListData.lists[0].group_counts[CardListData.lists[0].group] == 0)
                        PackOpening.mode = LIST_MODE_EMPTY;
                    else PackOpening.mode = LIST_MODE_CARDS;
                    PlaySfx(SOUND_CANCEL);
                    break;
            }
            break;
    }
    return 0;
}

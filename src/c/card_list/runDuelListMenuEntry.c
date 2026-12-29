#include "global.h"
#include "audio_ids.h"
#include "game/card_list.h"
#include "structs/CardListData.h"
#include "structs/CardListParams.h"
#include "structs/CardListScreen.h"

void PushCardListCommand(enum CardListCommand command, u32 a, u32 b, u32 c);
void ToggleListPictures(void);
void ToggleCardListChoice(struct CardListEntry *entry);
u16 FinishListChoice(void);
void RegroupCardList(u32 list);
void DrawSecondListPictures(void);
void ShowSecondListNames(void);
void DrawFirstListPictures(void);
void ShowFirstListNames(void);
void ShowCardAtCursor(void);
void SetCardMotion(enum CardMotion);
void PlaySfx(enum Sound sound);

void RunDuelListMenuEntry(u16 choice) {
    struct CardListEntry *entry = &CardListData.lists[0].entries[CardListData.lists[0].chosen];
    s32 at = CardListScreen.scroll[0].top + (u8)CardListScreen.scroll[0].cursor;
    enum Sound sound = SOUND_CONFIRM;

    switch (choice) {
        case LIST_MENU_SORT:
            PushCardListCommand(LIST_COMMAND_OPEN_SORT_BOX, 0, 0, 0);
            break;
        case LIST_MENU_PICTURES:
            CardListParams.marks_changed = 1;
            ToggleListPictures();
            break;
        case LIST_MENU_CHOOSE:
            CardListParams.marks_changed = 1;
            ToggleCardListChoice(entry);
            return;
        case LIST_MENU_FINISH:
            if (FinishListChoice()) PushCardListCommand(LIST_COMMAND_ASK_TO_LEAVE, 0, 0, 0);
            else sound = 3;
            break;
        case LIST_MENU_GROUPS:
            PushCardListCommand(LIST_COMMAND_CHOOSE_GROUP, 0, 0, 0);
            break;
        case LIST_MENU_LEAVE:
            PushCardListCommand(LIST_COMMAND_LEAVE, 0, 0, 0);
            return;
        case LIST_MENU_RESTORE_ORDER:
            CardListParams.marks_changed = 1;
            RegroupCardList(0);
            CardListScreen.scroll[CardListData.active_list].top = 0;
            CardListScreen.scroll[CardListData.active_list].cursor = 0;
            if (CardListData.active_list == 1) {
                if (CardListScreen.scroll[1].as_pictures) DrawSecondListPictures();
                else ShowSecondListNames();
            } else {
                if (CardListScreen.scroll[0].as_pictures) DrawFirstListPictures();
                else ShowFirstListNames();
            }
            CardListScreen.mode = LIST_MODE_CARDS;
            SetCardMotion(CARD_MOTION_COVER);
            ShowCardAtCursor();
            break;
        case LIST_MENU_LOOK_AT_FIELD:
            PushCardListCommand(LIST_COMMAND_LOOK_AT_FIELD, 0, 0, 0);
            break;
        case LIST_MENU_MOVE_UP:
            PushCardListCommand(LIST_COMMAND_MOVE_CARD, at - 1, 0, 0);
            break;
        case LIST_MENU_MOVE_DOWN:
            PushCardListCommand(LIST_COMMAND_MOVE_CARD, at + 1, 0, 0);
            break;
    }
    PlaySfx(sound);
}

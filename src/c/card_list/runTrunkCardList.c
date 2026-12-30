#include "global.h"
#include "structs/CardListData.h"
#include "structs/CardListScreen.h"
#include "game/card_list.h"
#include "structs/SysState.h"
#include "structs/TrunkScreen.h"

void PlaySfx(enum Sound);
void OpenListScrollBar(void);
void CopyPdaMap(u32 screen);
void SetCardMotion(CardMotion16);
void DrawFirstListPictures(void);
void ShowFirstListNames(void);
void DrawBanlistHeaders(u32 all);
void ClampTrunkScroll(void);
void DrawTrunkCursor(void);
void DrawNameAtListTop(void);
void DrawNameAtListBottom(void);
void DrawChosenCardInfo(struct CardListEntry *entry);
void DrawCopiesOfRow(u32 row);
void LoadChosenCardPicture(struct CardListEntry *entry);

#define LIMITS 3 /* the groups of the list: 1, 2 or 3 copies allowed */

#define SHOW_GROUP(shown, motion)                                      \
    list->group = (shown) % LIMITS;                                    \
    CopyPdaMap(list->group);                                           \
    SetCardMotion(motion);                                             \
    if (CardListScreen.scroll[0].as_pictures) DrawFirstListPictures(); \
    else ShowFirstListNames();                                         \
    DrawBanlistHeaders(0);                                             \
    ClampTrunkScroll();                                                \
    moved = 1

/* the keys in the trunk's list of the cards with a limit; 1 when the player leaves it */
s32 RunTrunkCardList(void) {
    s32 moved = 0;
    struct CardListHalf *list = CardListData.lists;

    if (SysState.keys_pressed & KEY_B) {
        FORGET_HELD_BUTTONS();
        CardListScreen.b_pressed = 1;
    }
    if (SysState.keys_pressed & KEY_R) {
        FORGET_HELD_BUTTONS();
        CardListScreen.r_pressed = 1;
    }
    if (HELD_LONG_ENOUGH(b_pressed, KEY_B, b_held_frames)) {
        FORGET_HELD_BUTTONS();
        OpenListScrollBar();
        TrunkScreen.step = LIST_MODE_SCROLL_BAR;
        return 0;
    }
    if (HELD_LONG_ENOUGH(r_pressed, KEY_R, r_held_frames)) {
        FORGET_HELD_BUTTONS();
        TrunkScreen.step = LIST_MODE_DESCRIPTION;
        return 0;
    }
    if (CHOSEN_CARD_MOVES) return 0;
    if (CardListScreen.scroll[0].drawing_names) return 0;
    if (SysState.keys_pressed & KEY_LEFT) {
        SHOW_GROUP(list->group + LIMITS - 1, CARD_MOTION_COVER);
    }
    if (SysState.keys_pressed & KEY_RIGHT) {
        SHOW_GROUP(list->group + 1, CARD_MOTION_UNCOVER);
    }
    if (SysState.keys_pressed & KEY_UP && ACTIVE_ENTRY != 0) {
        if (ACTIVE_SCROLL.cursor != 0) {
            ACTIVE_SCROLL.cursor--;
            DrawTrunkCursor();
        } else {
            ACTIVE_SCROLL.top--;
            DrawNameAtListTop();
        }
        SetCardMotion(CARD_MOTION_COVER);
        moved = 1;
    }
    if (SysState.keys_pressed & KEY_DOWN &&
        ACTIVE_ENTRY < CardListData.lists[0].group_counts[CardListData.lists[0].group] - 1) {
        if (ACTIVE_SCROLL.cursor < (u32)LAST_LIST_ROW) {
            ACTIVE_SCROLL.cursor++;
            DrawTrunkCursor();
        } else {
            ACTIVE_SCROLL.top++;
            DrawNameAtListBottom();
        }
        SetCardMotion(CARD_MOTION_UNCOVER);
        moved = 1;
    }
    if (moved) {
        struct CardListEntry *entry;

        list->chosen = LIST_PLACE(list->groups[list->group][ACTIVE_ENTRY]);
        entry = &CardListData.lists[0].entries[CardListData.lists[0].chosen];
        DrawChosenCardInfo(entry);
        DrawCopiesOfRow(CardListData.lists[0].chosen);
        LoadChosenCardPicture(entry);
        PlaySfx(SOUND_CURSOR);
    }
    if (SysState.keys_pressed & KEY_START) {
        TrunkScreen.step = LIST_MODE_CARD_DETAILS;
        TrunkScreen.box_step = 0;
        SetCardMotion(CARD_MOTION_LEAVE);
        PlaySfx(SOUND_CONFIRM);
        return 0;
    }
    if (SysState.keys_pressed & KEY_A) {
        TrunkScreen.step = LIST_MODE_MENU;
        PlaySfx(SOUND_CONFIRM);
        return 0;
    }
    if (SysState.keys_released & KEY_B && CardListScreen.b_pressed) {
        FORGET_HELD_BUTTONS();
        PlaySfx(SOUND_CANCEL);
        return 1;
    }
    return 0;
}

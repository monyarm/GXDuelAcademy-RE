#include "global.h"
#include "structs/CardListData.h"
#include "structs/CardListScreen.h"
#include "audio_ids.h"
#include "game/card_list.h"
#include "structs/PackOpening.h"
#include "structs/SysState.h"

void PlaySfx(enum Sound);
void OpenListScrollBar(void);
u16 SwitchOpenedPack(void);
void StartChoosingGroup(void);
void DrawNameAtListTop(void);
void DrawNameAtListBottom(void);
void SetCardMotion(CardMotion16);
void ShowOpenedCardAtCursor(void);

#define LAST_ROW 4

#define HELD_LONG_ENOUGH(pressed, key, held_frames) \
    (CardListScreen.pressed && SysState.keys_held & (key) && CardListScreen.held_frames++ > 16u)

#define GO_BACK_TO_GROUPS()              \
    FORGET_HELD_BUTTONS();               \
    StartChoosingGroup();                \
    PackOpening.mode = LIST_MODE_GROUPS; \
    PlaySfx(SOUND_CANCEL)

/* the keys in the list of the opened cards. Nothing reads what it returns, and only one way out returns something */
s32 RunOpenedCardListNavigation(void) {
    s32 moved = 0;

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
        PackOpening.mode = LIST_MODE_SCROLL_BAR;
    } else if (HELD_LONG_ENOUGH(r_pressed, KEY_R, r_held_frames)) {
        FORGET_HELD_BUTTONS();
        PackOpening.mode = LIST_MODE_DESCRIPTION;
    } else if (CardListScreen.card_motion <= CARD_MOTION_SHOWN &&
               PackOpening.animation_state == PACK_LIST_STILL && !SwitchOpenedPack() &&
               !CardListScreen.scroll[0].drawing_names) {
        if (SysState.keys_pressed & KEY_UP) {
            if (ACTIVE_ENTRY == 0) {
                GO_BACK_TO_GROUPS();
                return 0;
            }
            if (ACTIVE_SCROLL.cursor != 0) ACTIVE_SCROLL.cursor--;
            else {
                ACTIVE_SCROLL.top--;
                DrawNameAtListTop();
            }
            SetCardMotion(CARD_MOTION_COVER);
            moved = 1;
        }
        if (SysState.keys_pressed & KEY_DOWN &&
            ACTIVE_ENTRY < CardListData.lists[0].group_counts[CardListData.lists[0].group] - 1) {
            if (ACTIVE_SCROLL.cursor < (u32)LAST_ROW) ACTIVE_SCROLL.cursor++;
            else {
                ACTIVE_SCROLL.top++;
                DrawNameAtListBottom();
            }
            SetCardMotion(CARD_MOTION_UNCOVER);
            moved = 1;
        }
        if (moved) {
            ShowOpenedCardAtCursor();
            PlaySfx(SOUND_CURSOR);
        }
        if (SysState.keys_pressed & KEY_START) {
            PackOpening.mode = LIST_MODE_CARD_DETAILS;
            PackOpening.card_action_step = 0;
            SetCardMotion(CARD_MOTION_LEAVE);
            PlaySfx(SOUND_CONFIRM);
        } else if (SysState.keys_pressed & KEY_A) {
            PackOpening.mode = LIST_MODE_MENU;
            PlaySfx(SOUND_CONFIRM);
        } else if (SysState.keys_released & KEY_B) {
            if (CardListScreen.b_pressed) {
                GO_BACK_TO_GROUPS();
            }
        }
    }
}

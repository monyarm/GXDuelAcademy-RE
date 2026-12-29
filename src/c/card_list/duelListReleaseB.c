#include "global.h"
#include "game/card_list.h"
#include "audio_ids.h"
#include "structs/CardListScreen.h"

void PlaySfx(enum Sound);
void PushCardListCommand(enum CardListCommand, u32, u32, u32);

s32 DuelListReleaseB(void) {
    switch (CardListScreen.mode) {
        case LIST_MODE_CARDS:
            if (CardListScreen.b_pressed) {
                FORGET_HELD_BUTTONS();
                PushCardListCommand(LIST_COMMAND_CHOOSE_GROUP, 0, 0, 0);
                if (CardListScreen.no_groups) PlaySfx(SOUND_ERROR);
                else PlaySfx(SOUND_CANCEL);
                return 1;
            }
            break;
        case LIST_MODE_SCROLL_BAR:
            PushCardListCommand(LIST_COMMAND_CLOSE_SCROLL_BAR, CardListScreen.scroll_bar_entry, 0, 0);
            return 1;
    }
    return 0;
}

#include "global.h"
#include "game/card_list.h"
#include "audio_ids.h"
#include "game/gfx.h"
#include "structs/CardListScreen.h"
void PushCardListCommand(enum CardListCommand, u32, u32, u32);

s32 DeckListReleaseB(void) {
    u32 state = CardListScreen.mode;

    if (state == 0 && CardListScreen.b_pressed) {
        FORGET_HELD_BUTTONS();
        PushCardListCommand(LIST_COMMAND_CHOOSE_GROUP, 0, 0, 0);
        if (CardListScreen.no_groups) PlaySfx(SOUND_ERROR);
        else PlaySfx(SOUND_CANCEL);
        return 1;
    }
    return 0;
}

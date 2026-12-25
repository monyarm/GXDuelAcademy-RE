#include "global.h"
#include "game/card_animation.h"

u8 ScrollViewToRow(u32 row);

/* first brings the Deck into view */
s32 ShowDeckShuffleLayout2(s32 player) {
    switch (DuelState.screen_step) {
        case 0: {
            u8 view = ScrollViewToRow(player * 3 + 1);

            if (view) FieldView.view = view;
            DuelState.screen_step = 2;
            if (FieldView.moving) DuelState.screen_step = 1;
            return 0;
        }
        case 1:
            if (!FieldView.moving) DuelState.screen_step++;
            return 0;
            DECK_SHUFFLE_STEPS(2, c, FIELD_CARDS_C_SHUFFLE, 4, 1, 192 - player * 152, 72 - player * 32)
    }
    return 1;
}

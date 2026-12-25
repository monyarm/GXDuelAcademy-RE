#include "global.h"
#include "game/card_animation.h"

s32 ShowDeckShuffleLayout1(s32 player) {
    switch (DuelState.screen_step) {
        DECK_SHUFFLE_STEPS(0, a, FIELD_CARDS_A_SHUFFLE, 2, 1, 184 - player * 120, 88 - player * 64)
    }
    return 1;
}

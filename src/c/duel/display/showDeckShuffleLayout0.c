#include "global.h"
#include "game/card_animation.h"

s32 ShowDeckShuffleLayout0(s32 player) {
    switch (DuelState.screen_step) {
        DECK_SHUFFLE_STEPS(0, b, FIELD_CARDS_B_SHUFFLE, 4 - player * 2, 0, 184 - player * 136,
                           80 - player * 48)
    }
    return 1;
}

#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"

/* the opponent has a card in the hand (choice 0) or two in the deck (1) */
s32 CanUseDonZaloogChoice(struct CardEffectArgs *args, u32 unused, s32 choice) {
    switch (choice) {
        case 0:
            if (Duelist[OPPONENT(args->player)].hand_count != 0) goto possible;
            break;
        case 1:
            if (Duelist[OPPONENT(args->player)].deck_count > 1u) {
            possible:
                return 1;
            }
    }
    return 0;
}

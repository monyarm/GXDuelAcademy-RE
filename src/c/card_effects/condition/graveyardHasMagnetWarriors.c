#include "global.h"
#include "card_ids.h"
#include "card_predicates/magnet_warrior_cases.inc"
#include "game/card.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelField.h"

/* Alpha, Beta and Gamma The Magnet Warrior all in the graveyard (one bit each) */
s32 GraveyardHasMagnetWarriors(struct CardEffectArgs *args) {
    s32 found = 0;
    s32 i;
    for (i = 0; i < Duelist[args->player].graveyard_count; i++) {
        switch (card_number_to_id[LOCATION_CARD(Duelist[args->player].graveyard[i]).card]) {
            MAGNET_WARRIOR_MARK_CASES(found)
        }
    }
    if (found != MAGNET_WARRIOR_ALL) return 0;
    return 1;
}

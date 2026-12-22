#include "global.h"
#include "card_ids.h"
#include "card_predicates/skull_servant_cases.inc"
#include "game/card.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"

s32 CanTargetKingOfTheSkullServants(struct CardEffectArgs *args, u16 target) {
    if ((u16)CanTargetDesFeralImp(args, target) == 0) return 0;
    switch (card_number_to_id[LOCATION_CARD(target).card]) {
        SKULL_SERVANT_CASES
        return 1;
    }
    return 0;
}

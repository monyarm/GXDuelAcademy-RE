#include "global.h"
#include "card_predicates/defense_after_attack_cases.inc"
#include "game/action.h"
#include "card_ids.h"
#include "game/card.h"
#include "structs/Duelist.h"

void MarkMonsterCanAttack(void) {
    u32 player = LOCATION_PLAYER(ActionQueue.current.params[0]);
    u32 zone = LOCATION_SLOT(ActionQueue.current.params[0]);
    SetCardFlag(player, zone, CARD_FLAG_CAN_ATTACK);
    switch (card_number_to_id[LOCATION_CARD(ActionQueue.current.params[0]).card]) {
        DEFENSE_AFTER_ATTACK_CASES
        ClearCardFlag(player, zone, CARD_FLAG_ONCE_PER_TURN_EFFECT);
        break;
    }
    ClearCardFlag(player, zone, CARD_FLAG_CANNOT_ATTACK);
    ClearCardFlag(player, zone, CARD_FLAG_ATTACK_DECLARED);
    ActionQueue.running = 0;
}

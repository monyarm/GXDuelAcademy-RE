#include "global.h"
#include "game/action.h"
#include "card_ids.h"
#include "game/card.h"
#include "structs/Duelist.h"

void MarkMonsterCanAttack(void) {
    u32 player = LOCATION_PLAYER(ActionQueue.current.params[0]);
    u32 zone = LOCATION_SLOT(ActionQueue.current.params[0]);
    SetCardFlag(player, zone, CARD_FLAG_CAN_ATTACK);
    switch (card_number_to_id[LOCATION_CARD(ActionQueue.current.params[0]).card]) {
        case CARD_GOBLIN_ATTACK_FORCE:
        case CARD_TOON_GOBLIN_ATTACK_FORCE:
        case CARD_GIANT_ORC:
        case CARD_GOBLIN_ELITE_ATTACK_FORCE:
        case CARD_INDOMITABLE_FIGHTER_LEI_LEI:
            ClearCardFlag(player, zone, CARD_FLAG_ONCE_PER_TURN_EFFECT);
            break;
    }
    ClearCardFlag(player, zone, CARD_FLAG_CANNOT_ATTACK);
    ClearCardFlag(player, zone, CARD_FLAG_UNK_13);
    ActionQueue.running = 0;
}

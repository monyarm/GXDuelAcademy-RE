#include "global.h"
#include "card_ids.h"
#include "game/duel.h"
#include "structs/AttackPlan.h"
#include "structs/BattleState.h"
#include "structs/Duelist.h"

void CalculateBattle(struct BattleState *battle, u32 player, u16 zero_atk);

/* tries out an attack; a monster that removes the one it fights counts as destroying it, but the test takes a
   card's number for its id and never succeeds */
void WeighAttack(struct AttackPlan *plan) {
    struct BattleState *battle = &AiBattleState;

    battle->attacker = plan->attacker;
    battle->target = plan->target;
    battle->direct_attack = plan->direct;
    CalculateBattle(battle, 1, 0);
    plan->score = battle->sides[0].damage - battle->sides[1].damage;
    plan->result = battle->sides[0].destroyed;
    plan->result = (s32)plan->result | (battle->sides[1].destroyed ? ATTACK_DESTROYS_ATTACKER : 0);
    switch (LOCATION_CARD(battle->attacker).card) {
        case CARD_DIMENSIONAL_WARRIOR:
        case CARD_D_D_CRAZY_BEAST:
        case CARD_D_D_WARRIOR_LADY:
            plan->result |= ATTACK_DESTROYS_TARGET;
            break;
    }
}

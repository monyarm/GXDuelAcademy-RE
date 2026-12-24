#include "global.h"
#include "game/duel.h"
#include "structs/AttackPlan.h"
#include "structs/Duelist.h"

/* whether an attack is better than the best one found so far */
s32 IsBetterAttack(struct AttackPlan *best, struct AttackPlan *plan) {
    switch (plan->result) {
        case ATTACK_DESTROYS_NONE:
            if (plan->score > best->score) return 1;
            if (!best->direct && plan->direct) return 1;
            break;
        case ATTACK_DESTROYS_TARGET:
            switch (best->result) {
                case ATTACK_DESTROYS_NONE:
                case ATTACK_DESTROYS_ATTACKER:
                case ATTACK_DESTROYS_BOTH:
                    return 1;
            }
            if (plan->score > best->score) return 1;
            if ((u32)LOCATION_CARD(plan->attacker).atk < LOCATION_CARD(best->attacker).atk) return 1;
            break;
        case ATTACK_DESTROYS_ATTACKER:
            if (best->result != ATTACK_DESTROYS_ATTACKER) break;
            if (plan->score > best->score) return 1;
            break;
        case ATTACK_DESTROYS_BOTH:
            switch (best->result) {
                case ATTACK_DESTROYS_ATTACKER:
                case ATTACK_DESTROYS_BOTH:
                    if (plan->score > best->score) return 1;
            }
            break;
    }
    return 0;
}

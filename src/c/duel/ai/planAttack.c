#include "global.h"
#include "structs/AttackPlan.h"

void WeighAttack(struct AttackPlan *plan);

/* plans an attack and weighs it up */
void PlanAttack(struct AttackPlan *plan, u8 attacker, u8 target, u16 direct) {
    plan->attacker = attacker;
    plan->target = target;
    plan->direct = direct;
    WeighAttack(plan);
}

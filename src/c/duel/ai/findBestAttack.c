#include "global.h"
#include "game/duel.h"
#include "structs/AttackPlan.h"
#include "structs/TargetSelect.h"
#include "structs/DuelField.h"

void FastClearMemory(void *dst, s32 size);
s32 CanAttackDirectly(s32 player, u32 attacker);
s32 CountMonsters(s32 player);
void PlanAttack(struct AttackPlan *plan, u32 attacker, s32 target, s32 direct);
s16 IsBetterAttack(struct AttackPlan *best, struct AttackPlan *plan);

/* the best attack of a monster of the AI: directly or at one of the player's monsters */
s32 FindBestAttack(struct AttackPlan *best, u32 attacker) {
    struct AttackPlan plan;
    s32 found = 0;
    s32 i;
    const u8 *targets;

    FastClearMemory(best, sizeof(*best));
    best->score = -1;
    best->result = ATTACK_DESTROYS_ATTACKER;
    if (CanAttackDirectly(1, attacker) || CountMonsters(0) == 0) {
        PlanAttack(best, attacker, -1, 1);
        found = 1;
    }
    for (i = 0, targets = TargetSelect.field[0]; i <= 4; i++) {
        u8 target = *(u8 *)((u32)i + (u32)targets);

        if (target != LOCATION_NONE) {
            PlanAttack(&plan, attacker, target, 0);
            if (IsBetterAttack(best, &plan)) {
                *best = plan;
                found = 1;
            }
        }
    }
    return found;
}

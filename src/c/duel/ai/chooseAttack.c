#include "global.h"
#include "game/duel.h"
#include "structs/AttackPlan.h"
#include "structs/TargetSelect.h"

void FastClearMemory(void *dst, s32 size);
s32 CanMonsterAttack(u32 location);
s16 FindBestAttack(struct AttackPlan *best, u32 attacker);
s16 IsBetterAttack(struct AttackPlan *best, struct AttackPlan *plan);

/* the best attack of all the monsters of the AI; 0 if there is none */
s32 ChooseAttack(struct AttackPlan *best) {
    s32 attackers[5];
    struct AttackPlan plan;
    s32 count = 0;
    s32 found;
    s32 i;

    for (i = 0; i <= 4; i++) {
        u32 attacker = TargetSelect.field[1][i];

        if (attacker != LOCATION_NONE && CanMonsterAttack(attacker)) attackers[count++] = attacker;
    }
    FastClearMemory(best, sizeof(*best));
    found = 0;
    for (i = 0; i < count; i++) {
        if (FindBestAttack(&plan, attackers[i]) && IsBetterAttack(best, &plan)) {
            *best = plan;
            found = 1;
        }
    }
    return found;
}

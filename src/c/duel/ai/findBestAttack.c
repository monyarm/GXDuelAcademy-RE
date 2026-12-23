#include "global.h"
#include "structs/TargetSelect.h"
#include "structs/DuelField.h"

struct AttackPlanBits
{
    u16 unk_0;
    u8 unk_2_0:1;
    u8 unk_2_1:2;
    u8 unk_2_3:5;
    u8 unk_3;
    u8 unk_4;
    u8 unk_5[3];
};

void FastClearMemory(void *dst, s32 size);
s32 F_0801F980(s32 player, u32 attacker);
s32 CountMonsters(s32 player);
void F_08071890(void *plan, u32 attacker, s32 target, s32);
s16 F_080718B4(void *best, void *plan);

/* the best attack of a monster of the AI: directly or at one of the player's monsters */
s32 FindBestAttack(struct AttackPlanBits *best, u32 attacker) {
    struct AttackPlanBits plan;
    s32 found = 0;
    s32 i;
    const u8 *targets;

    FastClearMemory(best, sizeof(*best));
    *(u16 *)((u8 *)best + 2) |= 0xFFF8;
    best->unk_4 = 255;
    best->unk_2_1 = 2;
    if (F_0801F980(1, attacker) || CountMonsters(0) == 0) {
        F_08071890(best, attacker, -1, 1);
        found = 1;
    }
    for (i = 0, targets = TargetSelect.field[0]; i <= 4; i++) {
        u8 target = *(u8 *)((u32)i + (u32)targets);

        if (target != 255) {
            F_08071890(&plan, attacker, target, 0);
            if (F_080718B4(best, &plan)) {
                *best = plan;
                found = 1;
            }
        }
    }
    return found;
}

#include "global.h"
#include "structs/CardEffectArgs.h"

u16 CanTargetEquip(struct CardEffectArgs *args, u32 target);

/* the player's Equip Card can go on the monster at (target_player, target_zone) */
u32 F_08015A58(u32 player, u32 a1, u32 target_player, u32 target_zone) {
    struct
    {
        struct CardEffectArgs args;
        u8 unk_C[12];
    } effect;

    effect.args.player = player;
    return CanTargetEquip(&effect.args, (u16)((u8)target_player | (u8)target_zone << 8));
}

asm("movs r0, #0\nbx lr"); /* a function nothing calls */

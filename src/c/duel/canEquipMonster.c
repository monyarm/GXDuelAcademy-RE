#include "global.h"
#include "structs/CardEffectArgs.h"

u16 CanTargetEquip(struct CardEffectArgs *args, u32 target);

/* the player's Equip Card can go on the monster at (target_player, target_zone) */
u32 CanEquipMonster(u32 player, u32 a1, u32 target_player, u32 target_zone) {
    struct CardEffectArgs args;

    args.player = player;
    return CanTargetEquip(&args, (u16)((u8)target_player | (u8)target_zone << 8));
}

/* nothing calls this */
s32 F_08015A8C(void) {
    return 0;
}

#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"

u32 GetMonsterCardNumber(u32 player, u32 zone);
s32 IsMonsterFaceUp(u32 player, u32 zone);
u32 CanSwitchEquip(struct CardEffectArgs *args, u32 target);
u16 CanEquipMonster(u32, u32, u32, u32);

/* some face-up monster and some Spell or Trap in a zone the effect can use it on */
s32 ConditionCut5261(struct CardEffectArgs *args) {
    s32 player, zone, target_player, target_zone;

    for (player = 0; player < 2; player++)
        for (zone = 0; zone < 5; zone++)
            if (GetMonsterCardNumber(player, zone) && IsMonsterFaceUp(player, zone))
                for (target_player = 0; target_player < 2; target_player++)
                    for (target_zone = 5; target_zone < 10; target_zone++) {
                        s32 ok = 0;
                        if (CanSwitchEquip(args, (u8)target_player | (u16)(target_zone << 8))) ok = 1;
                        if (!CanEquipMonster(target_player, target_zone, player, zone)) ok = 0;
                        if (ok) return 1;
                    }
    return 0;
}

#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"

u32 GetMonsterCardNumber(u32 player, u32 zone);
s32 IsMonsterFaceUp(u32 player, u32 zone);
u32 F_0802A8A4(struct CardEffectArgs *args, u32 target);
u16 F_08015A58(u32, u32, u32, u32);

/* some face-up monster and some Spell or Trap in a zone the effect can use it on */
s32 ConditionCut5261(struct CardEffectArgs *args) {
    s32 player, zone, target_player, target_zone;

    for (player = 0; player < 2; player++)
        for (zone = 0; zone < 5; zone++)
            if (GetMonsterCardNumber(player, zone) && IsMonsterFaceUp(player, zone))
                for (target_player = 0; target_player < 2; target_player++)
                    for (target_zone = 5; target_zone < 10; target_zone++) {
                        s32 ok = 0;
                        if (F_0802A8A4(args, (u8)target_player | (u16)(target_zone << 8))) ok = 1;
                        if (!F_08015A58(target_player, target_zone, player, zone)) ok = 0;
                        if (ok) return 1;
                    }
    return 0;
}

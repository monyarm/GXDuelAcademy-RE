#include "global.h"
#include "card_ids.h"
#include "game/action.h"
#include "game/card.h"
#include "game/duel.h"
#include "structs/MonsterRecord.h"

s32 F_0806CE2C(u32 player, u32 location, u32 a2, u32 a3);
s32 CanActivateOutsideChain(u32 player, u32 location);
void TriggerCardEffectEventAtLocation(u32, u32);
s32 CountCardInZones(u16 card, s32 exclude, u32 players, u32 zones, s32 states, s32 flags);

/* a monster is flipped face-up: shows it, and its Flip Effect starts unless Royal Command forbids it */
s32 FlipMonsterFaceUp(void) {
    switch (MonsterRecord.step) {
        case 0:
            QueueActionParams(PLAYER_ACTION(MonsterRecord.player, ACTION_CHANGE_POSITION),
                              MonsterRecord.location, 1);
            QueueActionParams(85, MonsterRecord.location, 1);
            MonsterRecord.step++;
            break;
        case 1:
            if (F_0806CE2C(MonsterRecord.player, MonsterRecord.location, MonsterRecord.unk_5E_2,
                           MonsterRecord.unk_5C)) {
                MonsterRecord.unk_5E_13 = 0;
                if (IsFlipEffectMonster(MonsterRecord.card) &&
                    CanActivateOutsideChain(MonsterRecord.player, MonsterRecord.location) &&
                    CountCardInZones(CARD_ROYAL_COMMAND, LOCATION_NONE, PLAYER_MASK_BOTH,
                                     ZONE_MASK_SPELL_TRAP, 270, 1) == 0) {
                    u32 side = (MonsterRecord.player & 1) << 31;
                    u32 event = 0xE600000 | MonsterRecord.location;

                    TriggerCardEffectEventAtLocation(side | event, MonsterRecord.location);
                }
                MonsterRecord.step++;
            }
            break;
        default:
            return 1;
    }
    return 0;
}

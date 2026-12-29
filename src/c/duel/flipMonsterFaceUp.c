#include "global.h"
#include "card_ids.h"
#include "game/action.h"
#include "game/card.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/MonsterRecord.h"

s32 FinishSummon(u32 player, u32 location, u32 kind, u32 flags);
s32 CanActivateOutsideChain(u32 player, u32 location);
void TriggerCardEffectEventAtLocation(u32, u32);
s32 CountCardInZones(enum CardId card, s32 exclude, u32 players, enum ZoneMask zones,
                     enum CardStateMask states, s32 flags);

/* a monster is flipped face-up: shows it, and its Flip Effect starts unless Royal Command forbids it */
s32 FlipMonsterFaceUp(void) {
    switch (MonsterRecord.step) {
        case 0:
            QueueActionParams(PLAYER_ACTION(MonsterRecord.player, ACTION_CHANGE_POSITION),
                              MonsterRecord.location, 1);
            QueueActionParams(ACTION_SHOW_SUMMONED_MONSTER, MonsterRecord.location, 1);
            MonsterRecord.step++;
            break;
        case 1:
            if (FinishSummon(MonsterRecord.player, MonsterRecord.location, MonsterRecord.kind,
                             MonsterRecord.flags)) {
                MonsterRecord.finish_step = 0;
                if (IsFlipEffectMonster(MonsterRecord.card) &&
                    CanActivateOutsideChain(MonsterRecord.player, MonsterRecord.location) &&
                    CountCardInZones(CARD_ROYAL_COMMAND, LOCATION_NONE, PLAYER_MASK_BOTH,
                                     ZONE_MASK_SPELL_TRAP, 270, 1) == 0) {
                    TriggerCardEffectEventAtLocation(EFFECT_TRIGGER(MonsterRecord.player,
                                                                    CARD_EFFECT_EVENT_FLIP_SUMMONED,
                                                                    ORIGIN_MONSTER, MonsterRecord.location),
                                                     MonsterRecord.location);
                }
                MonsterRecord.step++;
            }
            break;
        default:
            return 1;
    }
    return 0;
}

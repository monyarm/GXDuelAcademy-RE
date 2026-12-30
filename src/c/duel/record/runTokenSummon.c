#include "global.h"
#include "game/action.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/MonsterRecord.h"

void QueueActionParams(enum Action action, u16 a, u16 b);
void TriggerCardEffectEvent(u32 player, u16 event, u32 cards);

s32 RunTokenSummon(void) {
    switch (MonsterRecord.step) {
        case 0:
            QueueActionParams(PLAYER_ACTION(MonsterRecord.player, ACTION_PLACE_TOKEN),
                              HALFWORD(MonsterRecord.location, (u8)MonsterRecord.card),
                              CARD_PLACE(MonsterRecord.zone_index, ZONE_MONSTER, MonsterRecord.zone, 1,
                                         MonsterRecord.defense_position));
            QueueActionParam(PLAYER_ACTION(MonsterRecord.player, ACTION_REFRESH_CARD_STATS),
                             MonsterRecord.location);
            MonsterRecord.step++;
            return 0;
    }
    TriggerCardEffectEvent(MonsterRecord.player, CARD_EFFECT_EVENT_SPECIAL_SUMMONED, MonsterRecord.location);
    return 1;
}

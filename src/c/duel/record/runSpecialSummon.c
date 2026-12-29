#include "global.h"
#include "game/action.h"
#include "game/duel.h"
#include "structs/DuelCard.h"
#include "structs/MonsterRecord.h"

void ActionMoveCard(u32 location, u32 settings);
void CheckExodiaNecross(void);
s32 FinishSummon(u32 player, u32 location, u32 kind, u32 flags);
void QueueActionParams(enum Action action, u16 a, u16 b);

/* 1 when it is over */
s32 RunSpecialSummon(void) {
    switch (MonsterRecord.step) {
        case 0:
            ActionMoveCard(MonsterRecord.location,
                           CARD_PLACE(MonsterRecord.player, ZONE_MONSTER, MonsterRecord.zone,
                                      MonsterRecord.face_up, MonsterRecord.defense_position));
            QueueActionParams(PLAYER_ACTION(MonsterRecord.player, ACTION_SET_CARD_FLAG),
                              MonsterRecord.location, CARD_FLAG_POSITION_FIXED);
            MonsterRecord.step++;
            return 0;
        case 1:
            CheckExodiaNecross();
            MonsterRecord.step++;
            return 0;
        case 2:
            QueueActionParams(ACTION_SHOW_SUMMONED_MONSTER, MonsterRecord.location, 1);
            MonsterRecord.step++;
            MonsterRecord.finish_step = 0;
            return 0;
        case 3:
            if (!FinishSummon(MonsterRecord.player, MonsterRecord.location, MonsterRecord.kind,
                              MonsterRecord.flags))
                return 0;
            MonsterRecord.finish_step = 0;
            MonsterRecord.step++;
            return 0;
    }
    return 1;
}

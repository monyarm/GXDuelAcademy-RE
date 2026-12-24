#include "global.h"
#include "game/action.h"
#include "structs/DuelCard.h"
#include "structs/MonsterRecord.h"

void ActionMoveCard(u32 location, u32 settings);
void F_080185D4(void);
s32 F_0806CE2C(u32 player, u32 location, u32 a2, u32 a3);
void QueueActionParams(u16 action, u16 a, u16 b);

/* 1 when it is over */
s32 RunMonsterRecordSummon(void) {
    switch (MonsterRecord.step) {
        case 0:
            ActionMoveCard(MonsterRecord.location,
                           MonsterRecord.player << 15 | (MonsterRecord.zone & 63) << 4 |
                               MonsterRecord.face_up << 3 | MonsterRecord.defense_position << 2);
            QueueActionParams(PLAYER_ACTION(MonsterRecord.player, ACTION_SET_CARD_FLAG),
                              MonsterRecord.location, CARD_FLAG_SUMMONED_THIS_TURN);
            MonsterRecord.step++;
            return 0;
        case 1:
            F_080185D4();
            MonsterRecord.step++;
            return 0;
        case 2:
            QueueActionParams(85, MonsterRecord.location, 1);
            MonsterRecord.step++;
            MonsterRecord.unk_5E_13 = 0;
            return 0;
        case 3:
            if (!F_0806CE2C(MonsterRecord.player, MonsterRecord.location, MonsterRecord.unk_5E_2,
                            MonsterRecord.unk_5C))
                return 0;
            MonsterRecord.unk_5E_13 = 0;
            MonsterRecord.step++;
            return 0;
    }
    return 1;
}

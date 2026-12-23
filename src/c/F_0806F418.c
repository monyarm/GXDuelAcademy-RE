#include "global.h"
#include "game/action.h"
#include "structs/MonsterRecord.h"

void F_080188AC(u32 location, u32 settings);
void F_080185D4(void);
s32 F_0806CE2C(u32 player, u32 location, u32 a2, u32 a3);
void QueueActionParams(u16 action, u16 a, u16 b);

/* one step of the summon MonsterRecord describes; 1 when it is over */
s32 F_0806F418(void) {
    switch (MonsterRecord.unk_5E_6) {
        case 0:
            F_080188AC(MonsterRecord.location, MonsterRecord.unk_3_0 << 15 |
                                                   (MonsterRecord.unk_3_1 & 63) << 4 |
                                                   MonsterRecord.unk_4_9 << 3 | MonsterRecord.unk_4_10 << 2);
            QueueActionParams(PLAYER_ACTION(MonsterRecord.unk_3_0, 59), MonsterRecord.location, 8);
            MonsterRecord.unk_5E_6++;
            return 0;
        case 1:
            F_080185D4();
            MonsterRecord.unk_5E_6++;
            return 0;
        case 2:
            QueueActionParams(85, MonsterRecord.location, 1);
            MonsterRecord.unk_5E_6++;
            MonsterRecord.unk_5E_13 = 0;
            return 0;
        case 3:
            if (!F_0806CE2C(MonsterRecord.unk_3_0, MonsterRecord.location, MonsterRecord.unk_5E_2,
                            MonsterRecord.unk_5C))
                return 0;
            MonsterRecord.unk_5E_13 = 0;
            MonsterRecord.unk_5E_6++;
            return 0;
    }
    return 1;
}

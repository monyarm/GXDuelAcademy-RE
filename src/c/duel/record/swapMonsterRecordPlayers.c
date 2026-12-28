#include "global.h"
#include "game/duel.h"
#include "structs/MonsterRecord.h"

/* the record came from the other GBA, which sees the players the other way round */
void SwapMonsterRecordPlayers(void) {
    MonsterRecord.location = LOCATION_SWAP_PLAYER(MonsterRecord.location);
    MonsterRecord.player = 0;
    MonsterRecord.step = 0;
    MonsterRecord.finish_step = 0;
    MonsterRecord.unused_60_4 = 0;
    MonsterRecord.unused_60_12 = 0;
    MonsterRecord.active = 1;
    MonsterRecord.from_link = 1;
    switch ((s32)MonsterRecord.kind) {
        case MONSTER_RECORD_TOKEN:
        case MONSTER_RECORD_TOKEN_ASK_POSITION: {
            u32 player = MonsterRecord.zone_index;

            MonsterRecord.zone_index = 1 - player;
            break;
        }
    }
}

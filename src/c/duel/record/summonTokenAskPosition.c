#include "global.h"
#include "tokens.h"
#include "structs/MonsterRecord.h"

s32 SummonTokenInPosition(u32 player, u32 to_player, enum Token token, u32 defense);

void SummonTokenAskPosition(u32 player, u32 to_player, enum Token token) {
    if ((u16)SummonTokenInPosition(player, to_player, token, 1) != 0)
        MonsterRecord.kind = MONSTER_RECORD_TOKEN_ASK_POSITION;
}

#include "global.h"
#include "game/action.h"
#include "structs/DuelField.h"
u32 Random(void);

/* tosses three coins: answer is the number of tails, unk_48 has a bit per head */
s32 TossThreeCoins(u32 player) {
    s32 i, heads, tails;

    if (DUEL_FIELD->select.action_step == 0) {
        heads = 0;
        tails = 0;
        for (i = 0; i <= 2; i++) {
            if (!(Random() & 1)) tails++;
            else heads |= MASK_BIT(i);
        }
        QueueActionParam(PLAYER_ACTION(player, ACTION_TOSS_THREE_COINS), heads);
        DUEL_FIELD->select.answer = tails;
        DUEL_FIELD->select.unk_48 = heads;
        DUEL_FIELD->select.action_step++;
        return 0;
    }
    return 1;
}

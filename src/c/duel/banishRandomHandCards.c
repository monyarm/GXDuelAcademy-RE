#include "global.h"
#include "structs/Duelist.h"
#include "game/duel.h"
#include "structs/DuelField.h"
#include "structs/EffectContext.h"

s32 Random(void);
void BanishCard(u32 player, u32 location, u32);

/* banishes `count` random cards of a hand, one every 10 frames; 1 at the end */
s32 BanishRandomHandCards(u32 player, u32 unused, u32 count) {
    s32 at;
    u8 step;

    if (Duelist[player].hand_count == 0) return 1;
    step = DUEL_FIELD->select.unk_44;
    if (step == 0) {
        EffectContext.unk_804 = step;
        EffectContext.unk_805 = count;
        DUEL_FIELD->select.unk_44++;
        return 0;
    }
    if (EffectContext.unk_805 != 0) {
        if (EffectContext.unk_804 < 10) {
            EffectContext.unk_804++;
            return 0;
        }
        at = Random() % Duelist[player].hand_count;
        QueueActionParam(PLAYER_ACTION(player, ACTION_REFRESH_SELECTED_CARD), Duelist[player].hand[at]);
        BanishCard(player, Duelist[player].hand[at], 0);
        EffectContext.unk_805--;
        EffectContext.unk_804 = 0;
        return 0;
    }
    return 1;
}

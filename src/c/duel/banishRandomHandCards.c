#include "global.h"
#include "structs/Duelist.h"
#include "game/duel.h"
#include "structs/DuelField.h"
#include "structs/EffectContext.h"

s32 Random(void);
void BanishCard(u32 player, u32 location, u32);

/* one every 10 frames; 1 at the end */
s32 BanishRandomHandCards(u32 player, u32 unused, u32 count) {
    s32 at;
    u8 step;

    if (Duelist[player].hand_count == 0) return 1;
    step = DUEL_FIELD->select.action_step;
    if (step == 0) {
        EffectContext.request_frames = step;
        EffectContext.cards_left = count;
        DUEL_FIELD->select.action_step++;
        return 0;
    }
    if (EffectContext.cards_left != 0) {
        if (EffectContext.request_frames < 10) {
            EffectContext.request_frames++;
            return 0;
        }
        at = Random() % Duelist[player].hand_count;
        QueueActionParam(PLAYER_ACTION(player, ACTION_REFRESH_SELECTED_CARD), Duelist[player].hand[at]);
        BanishCard(player, Duelist[player].hand[at], 0);
        EffectContext.cards_left--;
        EffectContext.request_frames = 0;
        return 0;
    }
    return 1;
}

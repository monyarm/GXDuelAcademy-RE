#include "global.h"
#include "structs/Duelist.h"
#include "card_ids.h"
#include "game/action.h"
#include "game/duel.h"
#include "structs/DuelField.h"
#include "structs/DuelProgress.h"

s32 CountCardInZones(u16 card, s32 exclude, u16 players, s32 zones, s32 states, s32 first_only);
s32 FindCardInZones(s32, s32, u32, s32, s32, s32, u8 *);
void QueueHighlightCard(u32 player, u32 location);
void InflictDamage(s32 player, s32 amount);

#define FIRE_PRINCESS_DAMAGE 500

/* gives the player Life Points; each of their Fire Princesses then takes 500 from the opponent */
void GainLifePoints(s32 player, u32 amount) {
    u8 from;
    u32 card;
    u32 players;
    s32 count, i;

    from = LOCATION_NONE;
    card = CARD_FIRE_PRINCESS;
    players = (u16)MASK_BIT(player);
    CountCardInZones(card, LOCATION_NONE, (u16)players, 1, 14, 0);
    if (amount == 0) return;
    QueueActionParams(PLAYER_ACTION(player, ACTION_GAIN_LP), WORD_PARAMS(amount));
    count = FindCardInZones(card, LOCATION_NONE, (u16)players, 1, 14, 0, &from);
    if (count > 0 && from != LOCATION_NONE) {
        QueueHighlightCard(player, from);
        for (i = 0; i < count; i++) InflictDamage(OPPONENT(player), FIRE_PRINCESS_DAMAGE);
        if (Duelist[OPPONENT(player)].life_points <= (u32)count * FIRE_PRINCESS_DAMAGE) {
            DuelProgress.phase_step = DUEL_STEP_FINISH_DUEL;
            DUEL_FIELD->select.phase_state = 0;
            DUEL_FIELD->select.phase_frames = 0;
        }
    }
}

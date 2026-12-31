#include "global.h"
#include "card_ids.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelField.h"
#include "structs/Duelist.h"
#include "structs/DuelProgress.h"
#include "game/duel.h"

s32 FindCardInZones(enum CardId card, s32 exclude, u16 players, enum ZoneMask zones,
                    enum CardStateMask states, s32 first_only, u8 *location);
void TriggerCardEffectEvent(u32 player, u16 event, u32 cards);

#define DARK_ROOM_DAMAGE 300

/* damage by an effect: none while Des Wombat protects the player, and 300 more for each Dark Room of Nightmare
   of the opponent */
void InflictDamage(s32 player, u32 amount) {
    u8 location = LOCATION_NONE;
    s32 wombat, count;

    if (amount == 0) return;
    wombat = FindCardInZones(CARD_DES_WOMBAT, LOCATION_NONE, PLAYER_MASK(player), ZONE_MASK_MONSTER,
                             STATE_FACE_UP_MONSTER, 1, &location);
    if (wombat != 0) {
        if (location != LOCATION_NONE)
            QueueActionParams(PLAYER_ACTION(player, ACTION_HIGHLIGHT_CARD), location, 1);
        return;
    }
    QueueActionParams(PLAYER_ACTION(player, ACTION_DAMAGE), WORD_PARAMS(amount));
    Duelist[player].total_damage += amount;
    if (Duelist[player].life_points <= amount) return;
    count =
        FindCardInZones(CARD_DARK_ROOM_OF_NIGHTMARE, LOCATION_NONE, PLAYER_MASK(OPPONENT(player)),
                        ZONE_MASK_SPELL_TRAP, STATE_FACE_UP | STATE_ATTACK | STATE_IN_EFFECT, 0, &location);
    if (count > 0 && location != LOCATION_NONE) {
        QueueActionParams(PLAYER_ACTION(OPPONENT(player), ACTION_HIGHLIGHT_CARD), location, 1);
        QueueActionParams(PLAYER_ACTION(player, ACTION_DAMAGE), (u16)(count * DARK_ROOM_DAMAGE), 0);
        if (Duelist[player].life_points <= amount + count * DARK_ROOM_DAMAGE) {
            DuelProgress.phase_step = DUEL_STEP_FINISH_DUEL;
            DUEL_FIELD->select.phase_state = 0;
            DUEL_FIELD->select.phase_frames = 0;
            return;
        }
    }
    TriggerCardEffectEvent(player, CARD_EFFECT_EVENT_DAMAGE, HALVES((u16)amount, player));
}

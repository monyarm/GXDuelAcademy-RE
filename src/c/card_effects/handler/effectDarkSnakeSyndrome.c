#include "global.h"
#include "structs/DuelField.h"
#include "card_ids.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"
#include "game/duel.h"
#include "structs/EffectContext.h"

s32 FindCardInZones(enum CardId card, u32 except, u32 players, enum ZoneMask zones, enum CardStateMask states,
                    u32 count, u8 *location);
void TriggerCardEffectEvent(u32 player, u32 event, u32 value);

/* deals damage to both players in each Standby Phase of the player: 200, doubled each time; Des Wombat protects its
   player, Dark Room of Nightmare adds 300 */
enum EffectHandlerStep EffectDarkSnakeSyndrome(struct CardEffectArgs *args)
{
    u16 damaged[2];
    u8 found;
    s32 i;
    s32 damage;

    if (args->negated) return EFFECT_HANDLER_STEP_DONE;
    if (args->origin == ORIGIN_FACE_UP && args->event == 2) {
        damage = 1 << LOCATION_CARD(args->location).turn_counter;
        damage *= 100;
        for (i = 0; i <= 1; i++) {
            damaged[i] = 1;
            if (FindCardInZones(CARD_DES_WOMBAT, LOCATION_NONE, (u16)PLAYER_MASK(i), ZONE_MASK_MONSTER,
                                STATE_FACE_UP_MONSTER, 1, &found)) {
                if (found != LOCATION_NONE)
                    QueueActionParams(PLAYER_ACTION(i, ACTION_HIGHLIGHT_CARD), found, 1);
                damaged[i] = 0;
            } else {
                QueueActionParams(PLAYER_ACTION(i, ACTION_DAMAGE), (u16)damage, (u16)((u32)damage >> 16));
                DUEL_FIELD->duelist[i].total_damage += damage;
            }
        }
        if (damaged[OPPONENT(args->player)]) {
            i = FindCardInZones(CARD_DARK_ROOM_OF_NIGHTMARE, LOCATION_NONE, (u16)PLAYER_MASK(args->player),
                                ZONE_MASK_SPELL_TRAP, STATE_FACE_UP | STATE_ATTACK | STATE_IN_EFFECT, 0,
                                &found);
            if (i > 0 && found != LOCATION_NONE) {
                QueueActionParams(PLAYER_ACTION(args->player == 0, ACTION_HIGHLIGHT_CARD), found, 1);
                QueueActionParams(PLAYER_ACTION(args->player == 0, ACTION_DAMAGE), (u16)(i * 300), 0);
            }
        }
        for (i = 0; i <= 1; i++)
            if (damaged[i])
                TriggerCardEffectEvent(args->player, CARD_EFFECT_EVENT_DAMAGE, HALVES((u16)damage, i));
    } else {
        QueueActionParam(PLAYER_ACTION(args->player, ACTION_RESET_TURN_COUNTER), args->location);
    }
    return EFFECT_HANDLER_STEP_DONE;
}

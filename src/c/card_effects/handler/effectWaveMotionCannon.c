#include "global.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelField.h"
#include "structs/Duelist.h"
#include "game/duel.h"

void MoveCardToGraveyard(u32 player, u32 location, u32 source);

/* counts the player's Standby Phases; in a Main Phase it can go to the Graveyard to deal 1000 damage for each */
s32 EffectWaveMotionCannon(struct CardEffectArgs *args) {
    if (args->negated) return 0;
    if (args->origin == ORIGIN_FACE_UP && args->event == 2 &&
        LOCATION_PLAYER(LOCATION_CARD(args->location).zone) == DUEL_FIELD->select.turn_player &&
        DUEL_FIELD->select.phase == PHASE_STANDBY) {
        QueueActionParam(PLAYER_ACTION(args->player, ACTION_INCREMENT_TURN_COUNTER), args->location);
        QueueActionParam(PLAYER_ACTION(args->player, ACTION_REFRESH_SELECTED_CARD), args->location);
        return 0;
    }
    if (args->origin == ORIGIN_FACE_UP &&
        LOCATION_PLAYER(LOCATION_CARD(args->location).zone) == DUEL_FIELD->select.turn_player &&
        LOCATION_SLOT(LOCATION_CARD(args->location).zone) == ZONE_SPELL_TRAP) {
        switch (DUEL_FIELD->select.phase) {
            case PHASE_MAIN_1:
            case PHASE_MAIN_2:
                QueueActionParam(PLAYER_ACTION(args->player, ACTION_REFRESH_SELECTED_CARD), args->location);
                MoveCardToGraveyard(args->player, args->location, args->location);
                InflictDamage(OPPONENT(args->player), LOCATION_CARD(args->location).turn_counter * 1000);
        }
        return 0;
    }
    QueueActionParam(PLAYER_ACTION(args->player, ACTION_RESET_TURN_COUNTER), args->location);
    return 0;
}

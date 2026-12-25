#include "global.h"
#include "structs/ActionQueue.h"
#include "structs/Duelist.h"
#include "game/action.h"
#include "game/duel.h"
#include "structs/DuelField.h"

void ResetOncePerTurnFlags(s32 location);

#define RESET_PILE_FLAGS(player, pile)                                  \
    for (i = 0; i < Duelist[player].pile##_count; i++) {                \
        u8 location = Duelist[player].pile[i];                          \
        if (location != LOCATION_NONE) ResetOncePerTurnFlags(location); \
    }

/* a new turn: what cards and players may do once a turn is allowed again */
void ActionBeginTurn(void) {
    s32 player;
    s32 i;
    u32 turn;
    u32 location;

    turn = ActionQueue.current.id >> 15;
    Duelist[turn].cannot_change_position = 0;
    Duelist[turn].summon_limits = 0;
    Duelist[turn].blue_eyes_attacked = 0;
    Duelist[turn].burst_stream_used = 0;
    Duelist[turn].red_eyes_attacked = 0;
    Duelist[turn].inferno_fire_blast_used = 0;
    if (Duelist[turn].next_summon_limits) {
        Duelist[turn].summon_limits = Duelist[turn].next_summon_limits;
        Duelist[turn].next_summon_limits = 0;
    }
    for (player = 0; player < 2; player++) {
        for (i = 0; i < 5; i++) {
            location = DUEL_FIELD->select.field[player][i];
            if (location != LOCATION_NONE) {
                ClearCardFlagAt(location, CARD_FLAG_POSITION_FIXED);
                ClearCardFlagAt(location, CARD_FLAG_CANNOT_ATTACK);
                ClearCardFlagAt(location, CARD_FLAG_CAN_ATTACK);
                ResetOncePerTurnFlags(location);
            }
        }
        for (i = 5; i <= 10; i++) {
            location = DUEL_FIELD->select.field[player][i];
            if (location != LOCATION_NONE) {
                if (!LOCATION_CARD(location).face_up) SetCardFlagAt(location, CARD_FLAG_SET_CARD_READY);
                ResetOncePerTurnFlags(location);
            }
        }
        RESET_PILE_FLAGS(player, graveyard)
        RESET_PILE_FLAGS(player, removed)
        RESET_PILE_FLAGS(player, hand)
        RESET_PILE_FLAGS(player, deck)
        Duelist[player].battle_phase_used = 0;
        Duelist[player].has_used_spell_trap = 0;
        Duelist[player].normal_summon_used = 0;
        Duelist[player].has_normal_summoned = 0;
        Duelist[player].has_special_summoned = 0;
        Duelist[player].unk_2AEF_3 = 0;
    }
    ActionQueue.running = 0;
}

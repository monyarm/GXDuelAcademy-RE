#include "global.h"
#include "structs/ActionQueue.h"
#include "structs/Duelist.h"
#include "card_ids.h"
#include "game/action.h"
#include "game/card.h"
#include "game/duel.h"
#include "structs/CardStats.h"
#include "structs/DuelField.h"

void EndLinksOfTurn(u16 location);

#define CLEAR_PILE_FLAGS(player, pile)                   \
    for (j = 0; j < Duelist[player].pile##_count; j++) { \
        u8 location = Duelist[player].pile[j];           \
        if (location != LOCATION_NONE) {                 \
            ClearCardFlagAt(location, CARD_FLAG_UNK_5);  \
            ClearCardFlagAt(location, CARD_FLAG_UNK_6);  \
        }                                                \
    }

/* what lasted until the end of the turn ends, and the counts of turns go on */
void ActionFinishTurn(void) {
    s32 i;
    s32 j;
    u8 location;
    u32 turn = ACTION_PLAYER();

    DUEL_FIELD->select.phase = PHASE_BETWEEN_TURNS;
    Duelist[turn].listed_location_count = 0;
    for (i = 0; i < 64; i++) Duelist[turn].listed_locations[i] |= LOCATION_NONE;
    Duelist[turn].waboku_active = 0;
    Duelist[turn].winged_kuriboh_active = 0;
    for (i = 0; i < 2; i++) {
        Duelist[i].cannot_change_position = 0;
        Duelist[i].summon_limits = 0;
        if (Duelist[i].countdown_active) Duelist[i].countdown_turns++;
        Duelist[i].destruction_punch_active = 0;
        Duelist[i].d_tribe_active = 0;
        Duelist[i].unused_2AEE_7 = 0;
        Duelist[i].mokey_mokey_smackdown_active = 0;
        Duelist[i].threatening_roar_active = 0;
        Duelist[i].kaminote_blow_active = 0;
        for (j = 0; j <= 4; j++) {
            location = DUEL_FIELD->select.field[i][j];
            if (location != LOCATION_NONE) {
                ClearCardFlagAt(location, CARD_FLAG_UNK_5);
                ClearCardFlagAt(location, CARD_FLAG_UNK_6);
                ClearCardFlagAt(location, CARD_FLAG_NO_ATTACK_THIS_TURN);
                if (TestCardFlagAt(location, CARD_FLAG_NO_ATTACK_UNTIL_NEXT_TURN_ENDS)) {
                    ClearCardFlagAt(location, CARD_FLAG_NO_ATTACK_UNTIL_NEXT_TURN_ENDS);
                    SetCardFlagAt(location, CARD_FLAG_NO_ATTACK_THIS_TURN);
                }
                if (LOCATION_U8_CARD(location).attack_lock_turns) LOCATION_U8_CARD(location).attack_lock_turns--;
                EndLinksOfTurn(location);
                if (card_number_to_id[LOCATION_U8_CARD(location).card] == CARD_THEINEN_THE_GREAT_SPHINX)
                    ClearCardFlagAt(location, CARD_FLAG_ONCE_PER_TURN_EFFECT_2);
            }
        }
        for (j = 5; j <= 10; j++) {
            location = DUEL_FIELD->select.field[i][j];
            if (location != LOCATION_NONE) {
                ClearCardFlagAt(location, CARD_FLAG_UNK_5);
                ClearCardFlagAt(location, CARD_FLAG_UNK_6);
                switch ((s32)CARD_STATS_RACE(card_stats[LOCATION_U8_CARD(location).card])) {
                    case TYPE_SPELL:
                    case TYPE_TRAP:
                        if (!LOCATION_U8_CARD(location).face_up &&
                            !TestCardFlagAt(location, CARD_FLAG_SET_CARD_READY))
                            SetCardFlagAt(location, CARD_FLAG_SET_CARD_READY);
                }
            }
        }
        CLEAR_PILE_FLAGS(i, hand)
        CLEAR_PILE_FLAGS(i, deck)
        CLEAR_PILE_FLAGS(i, graveyard)
    }
    ActionQueue.running = 0;
}

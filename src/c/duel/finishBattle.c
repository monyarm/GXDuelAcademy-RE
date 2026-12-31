#include "global.h"
#include "card_ids.h"
#include "card_predicates/defense_after_attack_cases.inc"
#include "game/action.h"
#include "game/card.h"
#include "game/duel.h"
#include "structs/BattleState.h"
#include "structs/DuelField.h"

void CleanupCardActions(void);
void ProcessCardActions(void);
void SendCardToGraveyard(u32 location, CardDestination16 destination, u32 by);
s32 GetCardLocationAtSlot(u32 player, enum Zone zone, s32 slot);
void QueueHighlightCard(u32 player, u32 location);
void ChangeBattlePosition(u32 player, u32 location, u32 defense, u32 by_player);

static inline void QueueSetFlag(u16 location, u16 flag) {
    QueueActionParams(PLAYER_ACTION(1, ACTION_SET_CARD_FLAG), location, flag);
}

/* last step of a battle: destroys the monsters that are to go after it, and turns those that defend after attacking */
u32 FinishBattle(s32 player) {
    s32 i;
    s32 any_destroyed = 0;

    CleanupCardActions();
    for (i = 0; i < 2; i++) {
        if (BattleState.sides[i].destroy_after_battle) {
            if (PLACE_ZONE(LOCATION_CARD(BattleState.sides[i].location).zone) == ZONE_MONSTER) {
                any_destroyed = 1;
                SendCardToGraveyard(BattleState.sides[i].location,
                                    CARD_MOVE_BY(player & 1) | CARD_MOVE_DESTROYED |
                                        CARD_DESTINATION_GRAVEYARD,
                                    LOCATION_NONE);
            }
        }
    }
    if (any_destroyed) {
        for (i = 0; i < 5; i++) {
            s32 location = GetCardLocationAtSlot(player, ZONE_SPELL_TRAP, i);

            if (location != LOCATION_NONE &&
                card_number_to_id[LOCATION_CARD(location).card] == CARD_ORD_5010) {
                QueueHighlightCard(player, location);
                break;
            }
        }
    }
    ProcessCardActions();
    for (i = 0; i < 5; i++) {
        s32 location = DUEL_FIELD->select.field[player][i];

        if (location != LOCATION_NONE && !IS_TOKEN_SLOT(LOCATION_SLOT(location))) {
            switch (card_number_to_id[LOCATION_CARD(location).card]) {
                DEFENSE_AFTER_ATTACK_CASES
                if (LOCATION_CARD(location).face_up && !LOCATION_CARD(location).defense_position &&
                    TestCardFlagAt(location, CARD_FLAG_ONCE_PER_TURN_EFFECT)) {
                    QueueHighlightCard(player, location);
                    ChangeBattlePosition(player, location, 0, 0);
                    QueueSetFlag(location, CARD_FLAG_POSITION_FIXED_AFTER_ATTACK);
                }
            }
        }
    }
    QueueAction(PLAYER_ACTION(player, ACTION_FORBID_ATTACKS));
    return 1;
}

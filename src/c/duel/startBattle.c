#include "global.h"
#include "card_ids.h"
#include "game/action.h"
#include "game/card.h"
#include "game/duel.h"
#include "structs/BattleState.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelField.h"

void TriggerCardEffectEvent(u32 player, u16 event, u32 cards);
void TriggerCardEffectEventAtLocation(u32 trigger, u32 cards);
u16 IsBattleInvalid(void);

/* the attack is declared: the attacked player's cards may respond, Fairy Box by itself; the next step runs the battle */
u16 StartBattle(s32 player) {
    s32 i, k;
    s32 answered;

    switch (DUEL_FIELD->select.phase_substep) {
        case 0:
            for (i = 0; i < 5; i++) BattleState.monsters[i] = DUEL_FIELD->select.field[1 - player][i];
            answered = 0;
            for (i = 0; i < 2; i++) {
                for (k = 5; k < 10; k++) {
                    s32 location = DUEL_FIELD->select.field[i][k];

                    if (location == LOCATION_NONE) continue;
                    switch (card_number_to_id[LOCATION_CARD(location).card]) {
                        case CARD_FAIRY_BOX:
                            if (LOCATION_CARD(location).face_up) {
                                s32 controller = LOCATION_PLAYER(LOCATION_CARD(location).zone);

                                if (controller == 1 - player &&
                                    PLACE_ZONE(LOCATION_CARD(location).zone) == ZONE_SPELL_TRAP &&
                                    !TestCardFlagAt(location, CARD_FLAG_NEGATED)) {
                                    answered = 1;
                                    TriggerCardEffectEventAtLocation(
                                        EFFECT_TRIGGER(controller, CARD_EFFECT_EVENT_ATTACK_DECLARED,
                                                       ORIGIN_FACE_UP, location),
                                        HALVES(BattleState.attacker, BattleState.target));
                                }
                            }
                            break;
                    }
                }
            }
            if (!answered)
                TriggerCardEffectEvent(1 - player, CARD_EFFECT_EVENT_ATTACK_DECLARED,
                                       HALVES(BattleState.attacker, BattleState.target));
            DUEL_FIELD->select.phase_substep++;
            break;
        case 1:
            if (IsBattleInvalid()) {
                DUEL_FIELD->select.phase_step = BATTLE_PHASE_CHOOSE_ATTACKER;
                DUEL_FIELD->select.phase_substep = 20;
            } else if (!BattleState.ended) {
                BattleState.step = BATTLE_STEP_START;
                BattleState.substep = 0;
                BattleState.unused_C[0] = 0;
                BattleState.unused_C[1] = 0;
                DUEL_FIELD->select.phase_substep++;
            }
            break;
        default:
            return 1;
    }
    return 0;
}

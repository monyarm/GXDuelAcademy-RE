#include "global.h"
#include "game/duel.h"
#include "structs/AttackPlan.h"
#include "structs/BattleForecast.h"
#include "structs/DuelField.h"

void FastClearMemory(void *at, u32 size);
u16 CanChangePosition(u32 location);
s32 CanMonsterAttack(u32 location);
void ClearCardFlagAt(u32 location, enum CardFlag flag);
void SetCardFlagAt(u32 location, enum CardFlag flag);
u16 ChooseAttack(struct AttackPlan *best);

/* into player 0's Graveyard, whoever's it is: the forecast is thrown away anyway */
#define TAKE_OFF_FIELD(location)                                                                     \
    DUEL_FIELD->select                                                                               \
        .field[LOCATION_PLAYER(LOCATION_CARD(location).zone)][ZONE_INDEX(LOCATION_CARD(location))] = \
        LOCATION_NONE;                                                                               \
    LOCATION_CARD(location).zone = PLAYER_ZONE(0, ZONE_GRAVEYARD)

/* plays out the AI's attacks of this turn, best first, on the duel's data (SaveDuelistsForAi keeps a copy): whether it
   attacks at all and the player is not left with the strongest monster */
s32 SimulateAiAttacks(struct BattleForecast *forecast) {
    s32 unused[5];
    struct AttackPlan plan;
    s32 highest_atk[2];
    s32 attacked, i, k;
    s32 searching = 1;

    for (i = 0; i < 5; i++) {
        u8 location = DUEL_FIELD->select.field[1][i];

        if (location == LOCATION_NONE) continue;
        if (LOCATION_U8_CARD(location).defense_position && CanChangePosition(location)) {
            LOCATION_U8_CARD(location).face_up = 1;
            LOCATION_U8_CARD(location).defense_position = 0;
        }
        ClearCardFlagAt(location, CARD_FLAG_CANNOT_ATTACK);
        if (CanMonsterAttack(location)) SetCardFlagAt(location, CARD_FLAG_CAN_ATTACK);
    }
    attacked = 0;
    FastClearMemory(forecast, sizeof(*forecast));
    do {
        switch (ChooseAttack(&plan)) {
            case 0:
                searching = 0;
                break;
            default:
                attacked = 1;
                ClearCardFlagAt(plan.attacker, CARD_FLAG_CAN_ATTACK);
                SetCardFlagAt(plan.attacker, CARD_FLAG_CANNOT_ATTACK);
                forecast->attackers[forecast->attacker_count] = plan.attacker;
                forecast->attacker_count++;
                forecast->score += plan.score;
                if (plan.result & ATTACK_DESTROYS_TARGET) {
                    TAKE_OFF_FIELD(plan.target);
                    forecast->destroyed++;
                }
                if (plan.result & ATTACK_DESTROYS_ATTACKER) {
                    TAKE_OFF_FIELD(plan.attacker);
                    forecast->lost++;
                }
                break;
        }
    } while (searching);
    for (i = 0; i < 2; i++) {
        highest_atk[i] = 0;
        for (k = 0; k < 5; k++) {
            u8 location = DUEL_FIELD->select.field[i][k];

            if (location != LOCATION_NONE && (u32)highest_atk[i] < (u32)LOCATION_U8_CARD(location).atk)
                highest_atk[i] = LOCATION_U8_CARD(location).atk;
        }
    }
    if (highest_atk[0] > highest_atk[1]) return 0;
    return attacked;
}

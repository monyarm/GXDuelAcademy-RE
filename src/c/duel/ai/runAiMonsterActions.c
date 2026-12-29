#include "global.h"
#include "structs/Duelist.h"
#include "card_ids.h"
#include "characters.h"
#include "game/action.h"
#include "game/card.h"
#include "game/duel.h"
#include "structs/ActionQueue.h"
#include "structs/AiState.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelField.h"
#include "structs/DuelQuote.h"
#include "structs/MonsterRecord.h"
#include "structs/SysState.h"

u16 CanChangePosition(u32 location);
s32 CanActivateOutsideChain(u32 player, u32 location);
void RecordFlipSummon(u32 player, u32 location);
void RecordNormalSummon(u32 player, s32 location, u32 tributes, u32 face_up);
u16 FindWeakestTributeForAi(s32 limit, u32 tribute_for, u32 source, s32 except);
enum NormalSummonWays GetNormalSummonWays(u32 player, u32 location);
void TriggerCardEffectEventAtLocation(u32 trigger, u32 values);
const char *GetCardName(u32 location);
extern u16 ai_group_flip_monsters[3];
extern u16 ai_group_ignition_monsters[6];

enum AiMonsterActionStep
{
    AI_MONSTERS_FLIP_SUMMON,
    AI_MONSTERS_USE_EFFECT,
    AI_MONSTERS_SUMMON_FOR_EFFECT,
    AI_MONSTERS_USE_SUMMONED = 5, /* the effect of the monster just summoned */
    AI_MONSTERS_ACTED = 10
};

static inline u8 ChosenLocation(void) {
    return AiState.action_location;
}

s32 RunAiMonsterActions(void) {
    s32 i;
    s32 k;

    switch (AiState.action_substep) {
        case AI_MONSTERS_FLIP_SUMMON: {
            u32 n;

            for (n = 0; n < ARRAY_SIZE(ai_group_flip_monsters); n++)
                for (i = 0; i < 2; i++)
                    for (k = 0; k < Duelist[i].slots_used; k++) {
                        s32 location = ((i & 1) << 7 & LOCATION_PLAYER_BIT) | LOCATION_SLOT(k);

                        if (card_number_to_id[Duelist[i].cards[k].card] == ai_group_flip_monsters[n] &&
                            Duelist[i].cards[k].zone == PLAYER_ZONE(1, ZONE_MONSTER) &&
                            !Duelist[i].cards[k].face_up && CanChangePosition(location) &&
                            CanActivateOutsideChain(1, location)) {
                            RecordFlipSummon(1, location);
                            QueueActionParams(ACTION_SET_CARD_FLAG, (u16)location, CARD_FLAG_POSITION_FIXED);
                            AiState.action_substep = AI_MONSTERS_ACTED;
                            return 0;
                        }
                    }
            AiState.action_substep++;
            return 0;
        }
        case AI_MONSTERS_USE_EFFECT:
            for (i = 0; i < ARRAY_SIZE(ai_group_ignition_monsters); i++)
                for (k = 0; k < 5; k++) {
                    u16 at = DUEL_FIELD->select.field[1][k];

                    if (at == LOCATION_NONE) continue;
                    if (IS_TOKEN_SLOT_U32(LOCATION_SLOT(at))) continue;
                    if (LOCATION_U8_CARD(at).face_up &&
                        card_number_to_id[LOCATION_U8_CARD(at).card] == ai_group_ignition_monsters[i] &&
                        CanActivateOutsideChain(1, at)) {
                        u32 trigger;

                        QueueActionParam(ACTION_REFRESH_SELECTED_CARD, at);
                        SayDuelQuote(SysState.duel_opponent, QUOTE_EFFECT, GetCardName(at), NULL);
                        trigger = EFFECT_TRIGGER(1, 0, ORIGIN_MONSTER, 0);
                        trigger |= at;
                        TriggerCardEffectEventAtLocation(trigger, 0);
                        AiState.action_substep = AI_MONSTERS_ACTED;
                        return 0;
                    }
                }
            AiState.action_substep++;
            return 0;
        case AI_MONSTERS_SUMMON_FOR_EFFECT:
            for (i = 0; i < ARRAY_SIZE(ai_group_ignition_monsters); i++)
                for (k = 0; k < Duelist[1].hand_count; k++) {
                    u32 at = Duelist[1].hand[k];
                    u16 first, second;
                    s32 level;
                    u16 card; /* read and never used */

                    if (at == LOCATION_NONE) continue;
                    if (card_number_to_id[LOCATION_U8_CARD(at).card] != ai_group_ignition_monsters[i])
                        continue;
                    if (!(GetNormalSummonWays(1, at) & (NORMAL_SUMMON_NOW | NORMAL_SUMMON_WITH_TRIBUTE)))
                        continue;
                    level = LOCATION_U8_CARD(at).level;
                    card = LOCATION_U8_CARD(at).card;
                    switch (level) {
                        case 0:
                            break;
                        case 1:
                        case 2:
                        case 3:
                        case 4:
                            RecordNormalSummon(1, at, NO_TRIBUTES, 1);
                            AiState.action_location = at;
                            AiState.action_substep = AI_MONSTERS_USE_SUMMONED;
                            return 0;
                        case 5:
                        case 6:
                            first = FindWeakestTributeForAi(9999, TRIBUTE_FOR_NORMAL_SUMMON,
                                                            LOCATION_CARD(at).card, LOCATION_NONE);
                            if (first == LOCATION_NONE) break;
                            RecordNormalSummon(
                                1, at, (u16)(LOW_BYTE(first) | LOCATION_NONE << 8) | NO_THIRD_TRIBUTE, 1);
                            AiState.action_location = at;
                            AiState.action_substep = AI_MONSTERS_USE_SUMMONED;
                            return 0;
                        default:
                            first = FindWeakestTributeForAi(9999, TRIBUTE_FOR_NORMAL_SUMMON,
                                                            LOCATION_U8_CARD(at).card, LOCATION_NONE);
                            second = FindWeakestTributeForAi(9999, TRIBUTE_FOR_NORMAL_SUMMON,
                                                             LOCATION_U8_CARD(at).card, first);
                            if (first == LOCATION_NONE || second == LOCATION_NONE) break;
                            RecordNormalSummon(
                                1, at, (u16)HALFWORD(LOW_BYTE(first), LOW_BYTE(second)) | NO_THIRD_TRIBUTE,
                                1);
                            AiState.action_location = at;
                            AiState.action_substep = AI_MONSTERS_USE_SUMMONED;
                            return 0;
                    }
                }
            AiState.action_substep++;
            return 0;
        case AI_MONSTERS_USE_SUMMONED: {
            u16 location;

            if (PLACE_ZONE(LOCATION_CARD((u8)(location = AiState.action_location)).zone) == ZONE_MONSTER &&
                (LOCATION_CARD((u8)(location = AiState.action_location)).zone & LOCATION_PLAYER_BIT) &&
                LOCATION_CARD((u8)(location = AiState.action_location)).face_up &&
                CanActivateOutsideChain(1, ChosenLocation())) {
                QueueActionParam(ACTION_REFRESH_SELECTED_CARD, AiState.action_location);
                TriggerCardEffectEventAtLocation(
                    EFFECT_TRIGGER(1, 0, ORIGIN_MONSTER, AiState.action_location), 0);
                AiState.action_substep = AI_MONSTERS_ACTED;
                return 0;
            }
            AiState.action_substep++;
            return 0;
        }
        case AI_MONSTERS_ACTED:
            return 1;
        default:
            AiState.action_state++;
            AiState.action_substep = 0;
            break;
    }
    return 0;
}

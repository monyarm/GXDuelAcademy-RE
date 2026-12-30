#ifndef GAME_FUSION_EFFECT_H
#define GAME_FUSION_EFFECT_H

#include "game/fusion.h"

/* The steps the effects that Fusion Summon share (EffectFusionSummon, EffectFusionFromGraveyard); they use the
   handler's `args`, `i` and `text`. */

#define CHOSEN_FUSION fusion_table[EffectContext.summon_record_index]

/* the AI has chosen the monster in advance (PrepareAiSummon) */
#define START_FUSION(Condition)                                        \
    if (!Condition(args, target)) return EFFECT_HANDLER_STEP_DONE;     \
    if (args->player != 0) {                                           \
        DuelState.chosen[0].location = AiWork.planned_summon.location; \
        return 126;                                                    \
    }                                                                  \
    AskQuestion(str_select_fusion_monster_in_the_list_to_spe)

/* ListMaterials(player, monster, out) returns how many cards can be its materials */
#define FIND_FUSION_MATERIALS(ListMaterials)                                                                 \
    {                                                                                                        \
        s32 record;                                                                                          \
                                                                                                             \
        EffectContext.monster_to_summon = DuelState.chosen[0].location;                                      \
        record = FusionRecordIndex(EffectContext.monster_to_summon);                                         \
        if (record < 0) return EFFECT_HANDLER_STEP_DONE;                                                     \
        EffectContext.summon_record_index = record;                                                          \
        EffectContext.candidate_count =                                                                      \
            ListMaterials(args->player, EffectContext.monster_to_summon, EffectContext.candidate_locations); \
        if (EffectContext.candidate_count == 0) return EFFECT_HANDLER_STEP_DONE;                             \
        if (args->player != 0) {                                                                             \
            for (i = 0; i < CHOSEN_FUSION.material_count; i++)                                               \
                DuelState.chosen[i].location = AiWork.planned_summon.materials[i];                           \
            return 124;                                                                                      \
        }                                                                                                    \
        ReplaceNumberInTemplate(text, str_select_6_d_7_monsters_in_the_list_to_use,                          \
                                CHOSEN_FUSION.material_count);                                               \
        AskQuestion(text);                                                                                   \
    }

#define CHOOSE_FUSION_MATERIALS()                                    \
    StartEffectCardList(EFFECT_LIST_EMPTY, 0);                       \
    for (i = 0; i < EffectContext.candidate_count; i++)              \
        AddLocationToCardList(EffectContext.candidate_locations[i]); \
    OpenEffectCardList(CHOSEN_FUSION.material_count, LIST_CHOOSE_MATERIALS)

/* UFOroid Fighter's ATK and DEF are the sum of its materials' ATK: tells its effect the two */
#define PASS_UFOROID_FIGHTER_MATERIALS(first, second)                                                   \
    if (card_number_to_id[LOCATION_CARD(EffectContext.monster_to_summon).card] == CARD_UFOROID_FIGHTER) \
    QueueActionParams3(PLAYER_ACTION(args->player, ACTION_SET_EFFECT_VALUE_BYTES),                      \
                       EffectContext.monster_to_summon, first, second)

#define SAY_FUSION_QUOTE() \
    if (args->player != 0) \
    SayDuelQuote(SysState.duel_opponent, QUOTE_FUSION_SUMMON, GetCardName(EffectContext.monster_to_summon), 0)

#define COUNT_FUSION_SUMMON()                                                                \
    if (Duelist[0].fusion_summons < 127u) Duelist[0].fusion_summons++;                       \
    if (SysState.duel_kind == DUEL_KIND_EXAM)                                                \
        if (SysState.duel == PRACTICAL_EXAM_FUSION && DUEL_FIELD->select.turn_player == 0 && \
            args->player == 0)                                                               \
    ExamDialogueShow(str_special_summon_a_monster_via_fusion_good)

void ExamDialogueShow(const char *text);
const char *GetCardName(u16 location);
void QueueActionParams3(enum Action action, u16 a, u16 b, u16 c);
void ReplaceNumberInTemplate(char *out, const char *text, s32 number);
void SendCardToGraveyard(u32 location, CardDestination16 destination, u32 source);

#endif

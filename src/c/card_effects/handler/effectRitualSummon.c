#include "global.h"
#include "structs/CardListParams.h"
#include "structs/Duelist.h"
#include "structs/TargetSelect.h"
#include "card_ids.h"
#include "game/card.h"
#include "game/duel.h"
#include "game/effect_list.h"
#include "game/ritual.h"
#include "strings/system_string.h"
#include "structs/AiWork.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelField.h"
#include "structs/DuelQuote.h"
#include "structs/DuelState.h"
#include "structs/EffectContext.h"
#include "structs/SysState.h"

void ExamDialogueShow(const char *text);
s32 FindRitualEntry(u16 card);
const char *GetCardName(u16 location);
s32 GetMonsterLevelAt(s32 location);
s32 ListRitualCandidates(s32 player, s32 ritual, u8 *candidates);
void SendCardToGraveyard(u32 location, CardDestination16 destination, u32 source);
u16 ConditionRitual(struct CardEffectArgs *args, u32 target);

/* a Ritual Spell: the Ritual Monster and its Tributes are chosen in lists, or by the AI in advance (PrepareAiRitualSummon) */
EffectHandlerStep16 EffectRitualSummon(struct CardEffectArgs *args, u32 target) {
    u8 candidates[512];
    s32 i, count;

    if (args->negated) return EFFECT_HANDLER_STEP_DONE;
    switch (EffectContext.handler_step) {
        case 128:
            EffectContext.handler_counter = 0;
            if (!ConditionRitual(args, 0)) return EFFECT_HANDLER_STEP_DONE;
            StartEffectCardList(EFFECT_LIST_EMPTY, 0);
            EffectContext.candidate_count = ListRitualCandidates(args->player, args->location, candidates);
            if (EffectContext.candidate_count == 1) {
                DuelState.chosen[0].location = candidates[0];
                return 126;
            }
            for (i = 0; i < EffectContext.candidate_count; i++) AddLocationToCardList(candidates[i]);
            AskQuestion(str_select_monster_in_the_list_to_special_su_3);
            return 127;
        case 127:
            OpenEffectCardList(1, LIST_CHOOSE);
            return 126;
        case 126:
            EffectContext.monster_to_summon = DuelState.chosen[0].location;
            EffectContext.summon_record_index =
                FindRitualEntry(LOCATION_U8_CARD(EffectContext.monster_to_summon).card);
            if (args->player != 0) return 120;
            AskQuestion(str_offer_monsters_to_meet_level_stars_requi);
            return 125;
        case 125:
            StartEffectCardList(EFFECT_LIST_EMPTY, 0);
            count = 0;
            for (i = 0; i < Duelist[args->player].hand_count; i++) {
                s32 location = Duelist[args->player].hand[i];

                if (location != EffectContext.monster_to_summon && GetMonsterLevelAt(location) > 0) {
                    AddLocationToCardList(location);
                    count++;
                }
            }
            for (i = 0; i < 5; i++) {
                s32 location = TargetSelect.field[args->player][i];

                if (GetMonsterLevelAt(location) > 0) {
                    AddLocationToCardList(location);
                    count++;
                }
            }
            InitCardListScreen(0, ritual_table[EffectContext.summon_record_index].level, DuelState.chosen,
                               LIST_CHOOSE_TRIBUTES);
            EffectContext.candidate_count = count;
            DuelState.list_step = 0;
            DuelState.overlay = OVERLAY_CARD_LIST;
            return 124;
        case 124:
            CleanupCardActions();
            for (i = 0; i < CardListParams.chosen_count; i++)
                SendCardToGraveyard(DuelState.chosen[i].location, CARD_DESTINATION_GRAVEYARD, args->location);
            ProcessCardActions();
            return 99;
        case 99:
            RecordSpecialSummonAskPosition(args->player, EffectContext.monster_to_summon, 1, 5);
            return EFFECT_HANDLER_STEP_SUMMONED;
        case EFFECT_HANDLER_STEP_SUMMONED:
            if (Duelist[0].ritual_summons < 127u) Duelist[0].ritual_summons++;
            if (SysState.duel_kind == DUEL_KIND_EXAM)
                if (SysState.duel == PRACTICAL_EXAM_RITUAL && DUEL_FIELD->select.turn_player == 0 &&
                    args->player == 0)
                    ExamDialogueShow(str_special_summon_a_monster_via_ritual_good);
            if (args->player != 0)
                SayDuelQuote(SysState.duel_opponent, QUOTE_SPECIAL_SUMMON,
                             GetCardName(AiWork.planned_summon.location), 0);
            break;
        case 120:
            if (AiWork.planned_summon.target != args->location) break;
            if (AiWork.planned_summon.location != EffectContext.monster_to_summon) break;
            CleanupCardActions();
            for (i = 0; i < AiWork.planned_summon.material_count; i++) {
                u32 move = CARD_DESTINATION_GRAVEYARD;
                s32 tribute = AiWork.planned_summon.materials[i];

                if (PLACE_ZONE(LOCATION_CARD(tribute).zone) == ZONE_MONSTER) move |= CARD_MOVE_TRIBUTED;
                SendCardToGraveyard(tribute, CARD_MOVE_BY(1) | move, args->location);
            }
            ProcessCardActions();
            return 99;
    }
    return EFFECT_HANDLER_STEP_DONE;
}

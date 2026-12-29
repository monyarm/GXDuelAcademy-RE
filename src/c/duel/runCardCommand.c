#include "global.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"
#include "card_ids.h"
#include "game/card.h"
#include "game/duel.h"
#include "game/special_summon.h"
#include "strings/system_string.h"
#include "structs/BattleState.h"
#include "structs/CardStats.h"
#include "structs/DuelField.h"
#include "structs/DuelState.h"
#include "structs/EffectContext.h"
#include "structs/PromptState.h"

void AskYesOrNoQuestion(const char *question);
void SetSelectedMonster(void);
void ChangeSelectedPosition(u32 command);
void FlipSummonSelected(void);
void UseFusionGate(void);
void RunDragonCannonFusion(void);
void RunSummonCommand(u32 face_up, u32 special);
void RunSpellTrapCommand(u32 activate, u32 in_chain, struct CardEffectArgs *respond_to);
void MoveCardToGraveyard(u32 player, u32 location, u32 source);
void TriggerCardEffectEventAtLocation(u32 trigger, u32 values);
void RecordSpecialSummonAskPosition(u32 player, u32 location, u32 face_up, enum SummonFlags flags);

#define COMMAND_CARD  LOCATION_CARD(DuelState.command_location)
#define COMMAND_STATS card_stats[COMMAND_CARD.card]
#define END_COMMAND()                           \
    {                                           \
        DUEL_FIELD->select.command_running = 0; \
        DUEL_FIELD->select.command_step = 0;    \
    }

/* carries out the command the player chose for a card */
void RunCardCommand(void) {
    switch (DuelState.command) {
        case COMMAND_SET:
            if (DuelState.command_player != 0) break;
            switch (DuelState.command_zone) {
                case ZONE_HAND:
                    if (CARD_STATS_IS_MONSTER(COMMAND_STATS)) RunSummonCommand(0, 0);
                    else RunSpellTrapCommand(0, 0, &EffectContext.respond_to[0]);
                    return;
                case ZONE_MONSTER:
                    SetSelectedMonster();
                    return;
            }
            break;
        case COMMAND_SUMMON:
            RunSummonCommand(1, 0);
            return;
        case COMMAND_SPECIAL_SUMMON:
            switch (DuelState.command_zone) {
                case ZONE_HAND:
                    RunSummonCommand(1, 1);
                    return;
                case ZONE_FUSION_DECK:
                    RunDragonCannonFusion();
                    return;
            }
            break;
        case COMMAND_DEFENSE_POSITION:
        case COMMAND_ATTACK_POSITION:
            switch (DuelState.command_zone) {
                case ZONE_MONSTER:
                    ChangeSelectedPosition(DuelState.command);
                    return;
            }
            break;
        case COMMAND_FLIP_SUMMON:
            switch (DuelState.command_zone) {
                case ZONE_MONSTER:
                    FlipSummonSelected();
                    return;
            }
            break;
        case COMMAND_ATTACK:
            BattleState.attacker = DuelState.command_location;
            DUEL_FIELD->select.phase_substep++;
            break;
        case COMMAND_DRAW:
            DUEL_FIELD->select.phase_state++;
            END_COMMAND();
            return;
        case COMMAND_ACTIVATE:
            switch (DuelState.command_zone) {
                case ZONE_HAND:
                    if (CARD_STATS_IS_MONSTER(COMMAND_STATS)) {
                        switch (card_number_to_id[COMMAND_CARD.card]) {
                            case CARD_THUNDER_DRAGON:
                                MoveCardToGraveyard(0, DuelState.command_location, LOCATION_NONE);
                                TriggerCardEffectEventAtLocation(
                                    EFFECT_TRIGGER(0, 0, ORIGIN_HAND, DuelState.command_location), 0);
                                break;
                        }
                    } else {
                        RunSpellTrapCommand(1, 0, &EffectContext.respond_to[0]);
                        return;
                    }
                    break;
                case ZONE_SPELL_TRAP:
                case ZONE_FIELD:
                    if (!COMMAND_CARD.face_up) QueueActionParam(ACTION_FLIP_CARD, DuelState.command_location);
                    if (COMMAND_CARD.face_up) {
                        TriggerCardEffectEventAtLocation(EFFECT_TRIGGER(0, EffectContext.respond_to[0].event,
                                                                        ORIGIN_FACE_UP,
                                                                        DuelState.command_location),
                                                         EffectContext.respond_to[0].event_value |
                                                             EffectContext.respond_to[0].event_value_2 << 16);
                    } else {
                        TriggerCardEffectEventAtLocation(EFFECT_TRIGGER(0, EffectContext.respond_to[0].event,
                                                                        ORIGIN_SET,
                                                                        DuelState.command_location),
                                                         EffectContext.respond_to[0].event_value |
                                                             EffectContext.respond_to[0].event_value_2 << 16);
                    }
                    if (DUEL_FIELD->select.phase > 1u) Duelist[0].has_used_spell_trap = 1;
                    break;
                case ZONE_MONSTER:
                    switch (card_number_to_id[COMMAND_CARD.card]) {
                        case CARD_RED_EYES_B_DRAGON:
                        case CARD_ORD_4372:
                        case CARD_ZOA: {
                            enum CardId metal = 0;
                            s32 i;

                            switch (card_number_to_id[COMMAND_CARD.card]) {
                                case CARD_ORD_4372:
                                    metal = CARD_ORD_4375;
                                    break;
                                case CARD_RED_EYES_B_DRAGON:
                                    metal = CARD_RED_EYES_BLACK_METAL_DRAGON;
                                    break;
                                case CARD_ZOA:
                                    metal = CARD_METALZOA;
                                    break;
                            }
                            if (metal == 0) {
                                END_COMMAND();
                                return;
                            }
                            for (i = 0; i < Duelist[0].deck_count; i++) {
                                if (card_number_to_id[LOCATION_CARD(Duelist[0].deck[i]).card] == metal) {
                                    TributeCard(0, DuelState.command_location, COMMAND_CARD.card);
                                    RecordSpecialSummonAskPosition(0, Duelist[0].deck[i], 1, SUMMON_PROPER);
                                    END_COMMAND();
                                    return;
                                }
                            }
                            END_COMMAND();
                            return;
                        }
                        default:
                            TriggerCardEffectEventAtLocation(
                                EFFECT_TRIGGER(0, EffectContext.respond_to[0].event, ORIGIN_MONSTER,
                                               DuelState.command_location),
                                0);
                            break;
                    }
                    break;
            }
            break;
        case COMMAND_FUSION:
            UseFusionGate();
            return;
        case COMMAND_SURRENDER:
            switch (DUEL_FIELD->select.command_step) {
                case 0:
                    AskYesOrNoQuestion(str_will_you_surrender);
                    DUEL_FIELD->select.command_step++;
                    break;
                case 1:
                    if (PromptState.answer != 0) {
                        Duelist[0].life_points = 0;
                        QueueActionParams(ACTION_SHOW_SURRENDER, 1, 0);
                    }
                    END_COMMAND();
                    break;
            }
            return;
    }
    END_COMMAND();
}

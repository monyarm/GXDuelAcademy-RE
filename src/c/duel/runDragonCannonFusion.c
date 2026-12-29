#include "global.h"
#include "audio_ids.h"
#include "card_ids.h"
#include "game/card.h"
#include "game/duel.h"
#include "game/special_summon.h"
#include "strings/system_string.h"
#include "structs/DuelField.h"
#include "structs/DuelState.h"
#include "structs/MonsterRecord.h"
#include "structs/PromptState.h"

s32 GetDragonCannonMaterial(u32 card, u32 which);
void AskYesOrNoQuestion(const char *question);
void FusionSummonDialogue(u32 player, u32 kind, enum CardId card, u32 source);
void RecordSpecialSummonAskPosition(u32 player, u32 location, u32 face_up, enum SummonFlags flags);

/* summons an XYZ Dragon Cannon or one of its parts' fusions from the Fusion Deck: the player picks it, then
   its two or three materials on the field, which are removed from play */
void RunDragonCannonFusion(void) {
    char text[64];
    s32 material;
    u32 location, tributes;
    u16 card;

    switch (DUEL_FIELD->select.command_step) {
        case 0:
            AskYesOrNoQuestion(str_will_you_special_summon_a_monster_to_the);
            DUEL_FIELD->select.command_step++;
            break;
        case 1:
            if (PromptState.answer == 0) {
                DUEL_FIELD->select.command_running = 0;
                if (!REGION_JP) break; /* the Japanese version asks on */
            }
            AskQuestion(str_select_fusion_monster_in_the_list_to_spe);
            DUEL_FIELD->select.command_step++;
            break;
        case 2:
            FusionSummonDialogue(0, 18, CARD_XY_DRAGON_CANNON, 0);
            DUEL_FIELD->select.summon_cost_step = 0;
            DUEL_FIELD->select.summon_cost_cards = 0;
            MonsterRecord.tributes = -1;
            DUEL_FIELD->select.command_step++;
            break;
        case 3:
            material = GetDragonCannonMaterial(LOCATION_CARD(DuelState.chosen[0].location).card,
                                               DUEL_FIELD->select.summon_cost_step);
            if (material > 0) {
                DUEL_FIELD->select.summon_cost_cards = CardIdToNumber(material);
                ReplaceStringInTemplate2(text, str_select_5_s_7_to_remove_from_the_field,
                                         GetCardNameFromOrdId(DUEL_FIELD->select.summon_cost_cards));
                AskQuestion(text);
                DUEL_FIELD->select.command_step++;
            } else {
                DUEL_FIELD->select.command_step = 4;
            }
            break;
        case 4:
            if (!PickFieldLocation(PICK_FIELD)) break;
            location = DUEL_FIELD->select.picked_location;
            card = LOCATION_U8_CARD(location).card;
            if (card == DUEL_FIELD->select.summon_cost_cards) {
                switch (DUEL_FIELD->select.summon_cost_step) {
                    case 0:
                        MonsterRecord.tributes = (u16)(location | 0xFF00) | NO_THIRD_TRIBUTE;
                        break;
                    case 1:
                        MonsterRecord.tributes =
                            HALFWORD(LOW_BYTE(MonsterRecord.tributes), location) | NO_THIRD_TRIBUTE;
                        break;
                    case 2:
                        MonsterRecord.tributes =
                            HALVES((u16)MonsterRecord.tributes, (u16)(location | 0xFF00));
                        break;
                }
                QueueActionParam(ACTION_REFRESH_SELECTED_CARD, location);
                MonsterRecord.tributes = MonsterRecord.tributes | 0xFF000000;
                DUEL_FIELD->select.summon_cost_step++;
                if (DUEL_FIELD->select.summon_cost_step <= 2u) {
                    u16 step = DUEL_FIELD->select.command_step;

                    step--;
                    DUEL_FIELD->select.command_step = step;
                } else {
                    DUEL_FIELD->select.command_step++;
                }
            } else {
                PlaySfx(SOUND_ERROR);
            }
            break;
        case 5:
            tributes = MonsterRecord.tributes;
            RecordSpecialSummonAskPosition(0, DuelState.chosen[0].location, 1, SUMMON_PROPER);
            MonsterRecord.tributes = tributes;
            DUEL_FIELD->select.command_step++;
            break;
        default:
            DUEL_FIELD->select.command_running = 0;
            break;
    }
}

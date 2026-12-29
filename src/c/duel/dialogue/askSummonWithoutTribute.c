#include "global.h"
#include "structs/Duelist.h"
#include "strings/system_string.h"
#include "structs/DuelField.h"
#include "structs/DuelState.h"
#include "structs/PromptState.h"
#include "structs/TargetSelect.h"
#include "game/duel.h"

s32 CountEmptyFieldSlots(u32 player);
s32 CountOtherTributableMonsters(u32 player, u32 except, enum TributeFor tribute_for, u16 source);
void AskYesOrNoQuestion(const char *text);

#define WITHOUT_TRIBUTE 1
#define TWO_TRIBUTES    2

#define OFFER_TWO_MONSTERS()                                          \
    AskYesOrNoQuestion(str_you_must_offer_2_monsters_to_summon_this); \
    DUEL_FIELD->select.summon_cost_cards = 0;                         \
    DUEL_FIELD->select.summon_cost_step = 0;                          \
    DUEL_FIELD->select.command_step = 2;                              \
    return 0

/* for a monster that needs no Tribute as the only card in the hand: how to summon it; 1 without a Tribute */
s32 AskSummonWithoutTribute(s32 player) {
    u32 step = DUEL_FIELD->select.summon_cost_step;

    if (step == 0) {
        s32 ways = 0;

        if (PLACE_ZONE(LOCATION_CARD(DuelState.command_location).zone) == ZONE_HAND &&
            Duelist[player].hand_count == 1 && CountEmptyFieldSlots(player) > 0)
            ways = WITHOUT_TRIBUTE;
        if (CountOtherTributableMonsters(player, LOCATION_NONE, TRIBUTE_FOR_NORMAL_SUMMON, LOCATION_NONE) > 1)
            ways |= TWO_TRIBUTES;
        switch (ways) {
            default:
                AskYesOrNoQuestion(str_you_can_summon_this_card_without_a_tribu);
                DUEL_FIELD->select.summon_cost_step++;
                return 0;
            case TWO_TRIBUTES:
                OFFER_TWO_MONSTERS();
            case WITHOUT_TRIBUTE:
                break;
        }
    } else if (PromptState.answer) {
        OFFER_TWO_MONSTERS();
    }
    return 1;
}

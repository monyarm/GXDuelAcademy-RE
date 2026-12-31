#include "global.h"
#include "game/card.h"
#include "game/duel.h"
#include "game/effect_list.h"
#include "strings/system_string.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelState.h"
#include "structs/Duelist.h"
#include "structs/EffectContext.h"

// name: low confidence, shared by Archlord Zerato; Light of Judgment
s32 CostSanctuary(struct CardEffectArgs *args) {
    char text[128];
    s32 i;
    switch (EffectContext.cost_step) {
        case 0:
            ReplaceStringInTemplate2(text, str_select_5_s_7_monster_in_your_hand_to_dis, attr_name_light);
            AskQuestion(text);
            EffectContext.cost_step++;
            break;
        case 1:
            StartEffectCardList(EFFECT_LIST_EMPTY, 0);
            for (i = 0; i < Duelist[args->player].hand_count; i++) {
                u32 location = Duelist[args->player].hand[i];
                if ((u32)LOCATION_U8_CARD(location).race <= TYPE_REPTILE &&
                    (u16)CardHasAttribute(location, ATTR_LIGHT))
                    AddLocationToCardList(location);
            }
            EffectContext.listing_location = args->location;
            OpenEffectCardList(1, LIST_CHOOSE);
            EffectContext.cost_step++;
            break;
        default:
            MoveCardToGraveyard(args->player, DuelState.chosen[0].location, args->location);
            return 1;
    }
    return 0;
}

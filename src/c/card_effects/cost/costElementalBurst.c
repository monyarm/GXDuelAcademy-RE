#include "global.h"
#include "structs/TargetSelect.h"
#include "card_ids.h"
#include "game/duel.h"
#include "game/effect_list.h"
#include "strings/system_string.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelField.h"
#include "structs/DuelState.h"
#include "structs/EffectContext.h"

s32 CostElementalBurst(struct CardEffectArgs *args) {
    char text[256];
    s32 i;
    switch (EffectContext.cost_step) {
        case 0:
            ReplaceNumberInTemplate(text, str_select_6_d_7_monsters_in_the_list_to_off, 4);
            AskQuestion(text);
            EffectContext.cost_step++;
            break;
        case 1:
            StartEffectCardList(EFFECT_LIST_EMPTY, 0);
            for (i = 0; i < 5; i++) {
                u32 location = TargetSelect.field[args->player][i];
                if (location != LOCATION_NONE &&
                    (u16)CanTributeCard(location, TRIBUTE_FOR_EFFECT, args->location))
                    AddLocationToCardList(location);
            }
            EffectContext.listing_location = args->location;
            OpenEffectCardList(4, LIST_CHOOSE_MATERIALS);
            EffectContext.cost_step++;
            break;
        case 2:
            CleanupCardActions();
            i = 0;
        next:
            SendCardToGraveyard(DuelState.chosen[i].location,
                                CARD_MOVE_BY(args->player) | CARD_MOVE_TRIBUTED | CARD_DESTINATION_GRAVEYARD,
                                args->location);
            if (++i < 4) goto next;
            ProcessCardActions();
            return 1;
    }
    return 0;
}

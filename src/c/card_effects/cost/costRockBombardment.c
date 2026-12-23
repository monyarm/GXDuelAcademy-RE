#include "global.h"
#include "game/card.h"
#include "game/duel.h"
#include "strings/system_string.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelState.h"
#include "structs/Duelist.h"
#include "structs/EffectContext.h"

#ifdef REGION_JP
#define ROCK_TEXT 0x144C
#else
#define ROCK_TEXT 0x1478
#endif
s32 CostRockBombardment(struct CardEffectArgs *args) {
    char text[256];
    switch (EffectContext.cost_step) {
        case 0:
            if (args->player) return 1;
            ReplaceStringInTemplate2(text, str_select_5_s_7_monster_to_send_to_the_grav,
                                     str_select_5_s_7_monster_to_send_to_the_grav + ROCK_TEXT);
            AskQuestion(text);
            EffectContext.cost_step++;
            break;
        case 1:
            FusionSummonDialogue(args->player, 18, card_number_to_id[LOCATION_CARD(args->location).card],
                                 args->location);
            EffectContext.cost_step++;
            break;
        default:
            MoveCardToGraveyard(args->player, DuelState.chosen[0].location, args->location);
            return 1;
    }
    return 0;
}

#include "global.h"
#include "card_ids.h"
#include "strings/system_string.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelState.h"
#include "structs/Duelist.h"
#include "structs/EffectContext.h"
#include "game/card.h"
#include "game/duel.h"
#include "game/effect_list.h"
#include "game/text.h"

u16 ConditionCanDraw(struct CardEffectArgs *args, u32 target);

/* draws a card for each Good Goblin Housekeeping in the Graveyard and this one, then puts a card of the hand under
   the Deck */
s32 EffectGoodGoblinHousekeeping(struct CardEffectArgs *args, u32 target) {
    char text[256];
    s32 i, count;

    if (args->negated) return 0;
    switch (EffectContext.handler_step) {
        case 128:
            if (!ConditionCanDraw(args, target)) return 0;
            count = 1;
            for (i = 0; i < Duelist[args->player].graveyard_count; i++)
                switch (card_number_to_id[LOCATION_CARD(Duelist[args->player].graveyard[i]).card]) {
                    case CARD_GOOD_GOBLIN_HOUSEKEEPING:
                        count++;
                }
            DrawCards(args->player, count);
            return 127;
        case 127:
            ReplaceNumberInTemplate(text, str_select_6_d_7_cards_in_your_hand_to_retur, 1);
            AskQuestion(text);
            return 126;
        case 126:
            ClearZoneEffects(5, 0);
            OpenEffectCardList(1, 1);
            return 125;
        case 125:
            ReturnCardToDeck(args->player, DuelState.chosen[0].location, 0,
                             LOCATION_CARD(args->location).card);
            return 10;
    }
    return 0;
}

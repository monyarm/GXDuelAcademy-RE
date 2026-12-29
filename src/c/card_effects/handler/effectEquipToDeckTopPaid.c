#include "global.h"
#include "structs/SaveData.h"
#include "strings/system_string.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"
#include "structs/EffectContext.h"
#include "structs/PromptState.h"
#include "game/duel.h"
#include "game/text.h"

EffectHandlerStep16 EffectEquip(struct CardEffectArgs *args, u32 target);

/* an Equip Spell that returns to the top of the Deck when it is sent to the Graveyard, for 500 Life Points */
EffectHandlerStep16 EffectEquipToDeckTopPaid(struct CardEffectArgs *args, u32 target) {
    char text[2][256];

    if (args->origin != ORIGIN_GRAVEYARD) return EffectEquip(args, target);
    switch (EffectContext.handler_step) {
        case 128:
            if (Duelist[args->player].life_points > 499u) {
                ReplaceStringInTemplate2(
                    text[0], str_5_s_7_has_been_sent_to_the_graveyard_wil,
                    IS_JAPANESE_ROM() && SAVE_JAPANESE_NAMES
                        ? card_names_jp + card_name_offsets_jp[LOCATION_CARD(args->location).card]
                        : card_names + card_name_offsets_lookup[LOCATION_CARD(args->location).card]);
                ReplaceNumberInTemplate(text[1], text[0], 500);
                AskYesOrNoQuestion(text[1]);
                return 127;
            }
            break;
        case 127:
            if (PromptState.answer != 0) {
                PayLifePoints(args->player, 500);
                ReturnCardToDeck(args->player, args->location, 1, LOCATION_CARD(args->location).card);
            }
            return EFFECT_HANDLER_STEP_100;
    }
    return EFFECT_HANDLER_STEP_DONE;
}

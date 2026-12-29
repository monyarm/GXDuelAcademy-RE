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

/* an Equip Spell that returns to the top of the Deck when it is sent to the Graveyard, for a Tribute */
EffectHandlerStep16 EffectAxeOfDespair(struct CardEffectArgs *args, u32 target) {
    char text[256];

    if (args->origin != ORIGIN_GRAVEYARD) return EffectEquip(args, target);
    switch (EffectContext.handler_step) {
        case 128:
            if (args->player == 1) return EFFECT_HANDLER_STEP_DONE;
            if (CountOtherTributableMonsters(args->player, 255, TRIBUTE_FOR_EFFECT, args->location) == 0)
                return EFFECT_HANDLER_STEP_100;
            ReplaceStringInTemplate2(
                text, str_5_s_7_has_been_sent_to_the_graveyard_wil_2,
                IS_JAPANESE_ROM() && SAVE_JAPANESE_NAMES
                    ? card_names_jp + card_name_offsets_jp[LOCATION_CARD(args->location).card]
                    : card_names + card_name_offsets_lookup[LOCATION_CARD(args->location).card]);
            AskYesOrNoQuestion(text);
            return 127;
        case 127:
            if (PromptState.answer == 0) return EFFECT_HANDLER_STEP_100;
            EffectContext.cost_step = 0;
            return 126;
        case 126:
            if (CostTributeMonster(args)) return 125;
            return 126;
        case 125:
            ReturnCardToDeck(args->player, args->location, 1, LOCATION_CARD(args->location).card);
            return EFFECT_HANDLER_STEP_100;
    }
    return EFFECT_HANDLER_STEP_DONE;
}

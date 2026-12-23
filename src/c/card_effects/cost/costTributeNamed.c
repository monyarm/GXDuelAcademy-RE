#include "global.h"
#include "card_ids.h"
#include "game/card.h"
#include "game/duel.h"
#include "strings/system_string.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelField.h"
#include "structs/EffectContext.h"

// name: low confidence, shared by Dedication through Light and Darkness; Knight's Title; Ultra Evolution Pill
#ifdef REGION_JP
#define TYPE_TEXT 0x375A
#else
#define TYPE_TEXT 0x3592
#endif
s32 CostTributeNamed(struct CardEffectArgs *args) {
    char text[128];
    if (EffectContext.cost_step == 0) {
        switch (card_number_to_id[LOCATION_CARD(args->location).card]) {
            case CARD_KNIGHTS_TITLE:
            case CARD_DEDICATION_THROUGH_LIGHT_AND_DARKNESS:
                ReplaceStringInTemplate2(text, str_offer_5_s_7_on_the_field,
                                         GetCardNameFromOrdId((u16)CardIdToNumber(CARD_DARK_MAGICIAN)));
                break;
            case CARD_ULTRA_EVOLUTION_PILL:
                ReplaceStringInTemplate2(text, str_select_5_s_7_monster_to_offer,
                                         str_select_5_s_7_monster_to_offer + TYPE_TEXT);
                break;
        }
        AskQuestion(text);
        EffectContext.cost_step++;
    } else if (PickFieldLocation(PICK_MONSTER)) {
        u32 location = DUEL_FIELD->select.picked_location;
        if (CallCanTarget(args, location)) {
            QueueActionParam(args->player ? 0x8001 : 1, location);
            TributeCard(args->player, location, args->location);
            return 1;
        }
        PlaySfx(3);
    }
    return 0;
}

#include "global.h"
#include "card_ids.h"
#include "game/duel.h"
#include "strings/system_string.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelField.h"
#include "structs/EffectContext.h"

#ifdef REGION_JP
#define NINJA_TEXT 0x2F4A
#else
#define NINJA_TEXT 0x2E70
#endif

s32 SelectTargetNinjitsuArtOfTransformation(struct CardEffectArgs *args) {
    char text[256];
    switch (EffectContext.select_target_step) {
        case 0:
            args->target_count = 0;
            ReplaceStringInTemplate2(text, str_select_5_s_7_to_offer, str_select_5_s_7_to_offer + NINJA_TEXT);
            AskQuestion(text);
            EffectContext.select_target_step++;
            break;
        default:
            if (PickFieldLocation(PICK_FACE_UP_MONSTER)) {
                u32 location = DUEL_FIELD->select.picked_location;
                if (!CallCanTarget(args, location)) return 0;
                {
                    AddEffectTarget(args, LOCATION_U8_CARD(location).level);
                    TributeCard(args->player, location, LOCATION_U8_CARD(args->location).card);
                    return 1;
                }
            }
            break;
    }
    return 0;
}

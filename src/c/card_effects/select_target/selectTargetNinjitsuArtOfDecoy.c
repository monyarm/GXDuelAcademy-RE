#include "global.h"
#include "card_ids.h"
#include "game/duel.h"
#include "strings/system_string.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelField.h"
#include "structs/EffectContext.h"
#include "structs/SysState.h"

#ifdef REGION_JP
#define NINJA_TEXT  0x295A
#define PROMPT_TEXT 0xC14
#else
#define NINJA_TEXT  0x27DE
#define PROMPT_TEXT 0xB6C
#endif

s32 SelectTargetNinjitsuArtOfDecoy(struct CardEffectArgs *args) {
    char text[256];
    switch (EffectContext.select_target_step) {
        case 0:
            args->target_count = 0;
            ReplaceStringInTemplate2(text, str_select_5_s_7_as_a_target,
                                     str_select_5_s_7_as_a_target + NINJA_TEXT);
            AskQuestion(str_select_5_s_7_as_a_target + PROMPT_TEXT);
            EffectContext.select_target_step++;
            break;
        default:
            if (SysState.keys_pressed & KEY_B) {
                EffectContext.select_target_step = 0;
            } else if (PickFieldLocation(PICK_FACE_UP_MONSTER)) {
                u32 location = DUEL_FIELD->select.picked_location;
                if (CanTargetNinjitsuArtOfDecoy(args, location) && SelectEffectTarget(args, location))
                    return 1;
                PlaySfx(3);
            }
            break;
    }
    return 0;
}

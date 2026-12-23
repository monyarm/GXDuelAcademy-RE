#include "global.h"
#include "card_ids.h"
#include "game/card.h"
#include "game/duel.h"
#include "strings/system_string.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelField.h"
#include "structs/EffectContext.h"
#include "structs/SysState.h"

#ifdef REGION_JP
#define SECOND_TEXT 0x2518
#else
#define SECOND_TEXT 0x259A
#endif

s32 SelectTargetMakiu(struct CardEffectArgs *args) {
    char template[256];
    char text[256];
    switch (EffectContext.select_target_step) {
        case 0:
            ReplaceStringInTemplate2(template, str_select_face_up_5_s_7_or_5_s_7_monster_on,
                                     GetCardNameFromOrdId((u16)CardIdToNumber(CARD_SUMMONED_SKULL)));
            ReplaceStringInTemplate2(text, template,
                                     str_select_face_up_5_s_7_or_5_s_7_monster_on + SECOND_TEXT);
            AskQuestion(text);
            args->target_count = 0;
            EffectContext.select_target_step++;
            break;
        default:
            if (SysState.keys_pressed & KEY_B) {
                EffectContext.select_target_step = 0;
            } else if (PickFieldLocation(PICK_FACE_UP_MONSTER)) {
                u32 location = DUEL_FIELD->select.picked_location;
                if (CanTargetMakiu(args, location)) {
                    SelectEffectTarget(args, location);
                    return 1;
                }
                PlaySfx(3);
            }
            break;
    }
    return 0;
}

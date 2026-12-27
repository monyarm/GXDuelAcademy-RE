#include "global.h"
#include "audio_ids.h"
#include "card_ids.h"
#include "game/duel.h"
#include "strings/system_string.h"
#include "structs/CardEffectArgs.h"
#include "structs/EffectContext.h"
#include "structs/SysState.h"

// used only by cut card 5264 (Skull Lair); names from the Konami card id (YGOPRODeck)
s32 SelectTargetCut5264(struct CardEffectArgs *args) {
    char text[64];
    char text2[128];
    switch (EffectContext.select_target_step) {
        case 0:
            args->target_count = 0;
            AskQuestion(str_select_monster_to_destroy);
            EffectContext.select_target_step++;
            return 0;
        case 1:
            if (SysState.keys_pressed & KEY_B) {
                EffectContext.select_target_step = 0;
                return 0;
            }
            if (PickFieldLocation(PICK_BOTH(PICK_FACE_UP_MONSTER))) PlaySfx(SOUND_ERROR);
            return 0;
        case 2:
            ReplaceNumberInTemplate(text, str_select_6_d_7_monsters_to_remove_from_the,
                                    EffectContext.select_target_value);
            AskQuestion(text);
            EffectContext.select_target_step++;
            return 0;
        case 3:
            FusionSummonDialogue(args->player, 18, CARD_ORD_5264, 0);
            EffectContext.select_target_step++;
            return 0;
        case 4:
            EffectContext.select_target_value--;
            EffectContext.select_target_step++;
            return 0;
        case 5:
            if (EffectContext.select_target_value) {
                ReplaceNumberInTemplate(text2, str_there_are_6_d_7_remaining, EffectContext.select_target_value);
                AskQuestion(text2);
                EffectContext.select_target_step = 3;
                return 0;
            }
            return 1;
        default:
            return 1;
    }
    return 0;
}

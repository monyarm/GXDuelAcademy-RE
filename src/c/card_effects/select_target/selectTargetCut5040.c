#include "global.h"
#include "audio_ids.h"
#include "game/card.h"
#include "game/duel.h"
#include "strings/system_string.h"
#include "structs/CardEffectArgs.h"
#include "structs/EffectContext.h"
#include "structs/SysState.h"

s32 SelectTargetCut5040(struct CardEffectArgs *args) {
    char text[256];
    s32 i;
    switch (EffectContext.select_target_step) {
        case 0:
            args->target_count = 0;
            for (i = 0; i < 5; i++) {
                GetMonsterCardNumber(OPPONENT(args->player), i);
                if (IsMonsterFaceUp(OPPONENT(args->player), i) &&
                    GetMonsterCardNumber(OPPONENT(args->player), i) &&
                    (u16)GetCurrentRace(OPPONENT(args->player), i) == TYPE_MACHINE) {
                    ReplaceStringInTemplate2(text, str_select_opponents_s_monster_to_gain_contr,
                                             type_name_machine);
                    AskQuestion(text);
                    EffectContext.select_target_step++;
                    return 0;
                }
            }
            return 1;
        default:
            if (SysState.keys_pressed & KEY_B) {
                EffectContext.select_target_step = 0;
            } else if (PickFieldLocation(PICK_OPPONENT(PICK_FACE_UP_MONSTER))) {
                PlaySfx(SOUND_ERROR);
            }
            break;
    }
    return 0;
}

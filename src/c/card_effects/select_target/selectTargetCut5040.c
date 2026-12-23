#include "global.h"
#include "game/card.h"
#include "game/duel.h"
#include "strings/system_string.h"
#include "structs/CardEffectArgs.h"
#include "structs/EffectContext.h"
#include "structs/SysState.h"

#ifdef REGION_JP
#define PROMPT_TEXT  0x4E
#define MACHINE_TEXT (PROMPT_TEXT + 0x246A)
#else
#define PROMPT_TEXT  0x38
#define MACHINE_TEXT (PROMPT_TEXT + 0x24FA)
#endif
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
                    (u16)F_08015A08(OPPONENT(args->player), i) == TYPE_MACHINE) {
                    ReplaceStringInTemplate2(text, str_select_face_up_5_s_7_or_5_s_7_monster_on + PROMPT_TEXT,
                                             str_select_face_up_5_s_7_or_5_s_7_monster_on + MACHINE_TEXT);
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
                PlaySfx(3);
            }
            break;
    }
    return 0;
}

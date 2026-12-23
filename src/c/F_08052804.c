#include "global.h"
#include "structs/TextState.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelField.h"
#include "structs/EffectContext.h"
#include "structs/SysState.h"
#include "strings/system_string.h"
void AskQuestion(const char *text);
u32 PickFieldLocation(u32 mask);
s32 SelectEffectTarget(struct CardEffectArgs *args, u32 location);

/* lets the player pick a face-down card of the opponent; B goes back */
s32 F_08052804(struct CardEffectArgs *args) {
    u32 step = EffectContext.select_target_step;

    if (step == 0) {
        AskQuestion(str_select_1_opponents_face_down_card_as_a);
        args->target_count = 0;
        EffectContext.select_target_step++;
    } else if (SysState.keys_pressed & KEY_B) {
        EffectContext.select_target_step = 0;
    } else if (PickFieldLocation(0xD20000)) {
        if (SelectEffectTarget(args, DUEL_FIELD->select.picked_location)) return 1;
        PlaySfx(3);
    }
    return 0;
}

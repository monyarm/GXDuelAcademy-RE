#include "global.h"
#include "audio_ids.h"
#include "game/duel.h"
#include "structs/TextState.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelField.h"
#include "structs/EffectContext.h"
#include "structs/SysState.h"
#include "strings/system_string.h"
void AskQuestion(const char *text);
u32 PickFieldLocation(enum PickMask mask);
s32 SelectEffectTarget(struct CardEffectArgs *args, u32 location);

/* B goes back */
s32 PickOpponentFaceDownCard(struct CardEffectArgs *args) {
    u32 step = EffectContext.select_target_step;

    if (step == 0) {
        AskQuestion(str_select_1_opponents_face_down_card_as_a);
        args->target_count = 0;
        EffectContext.select_target_step++;
    } else if (SysState.keys_pressed & KEY_B) {
        EffectContext.select_target_step = 0;
    } else if (PickFieldLocation(PICK_OPPONENT(PICK_FACE_DOWN_MONSTER | PICK_FACE_DOWN_SPELL_TRAP))) {
        if (SelectEffectTarget(args, DUEL_FIELD->select.picked_location)) return 1;
        PlaySfx(SOUND_ERROR);
    }
    return 0;
}

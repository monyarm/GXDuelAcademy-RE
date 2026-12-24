#include "global.h"
#include "structs/SaveData.h"
#include "structs/ScriptedDuel.h"

/* what TurnOffAnimationOptions kept */
void RestoreAnimationOptions(void) {
    struct SaveCard *options = &SAVE_OPTIONS;
    struct ScriptedDuel *duel = &ScriptedDuel;

    options->animation_speed = duel->animation_speed;
    options->unk_0_6 = duel->option_0_6;
}

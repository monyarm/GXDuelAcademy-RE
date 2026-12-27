#include "global.h"
#include "structs/EndingScreen.h"
#include "structs/TextState.h"
#include "game/steps.h"
#include "structs/SysState.h"
#include "structs/Dialogue.h"

extern const StepFunc dialogue_steps[];

/* one frame of the dialog; when it is over (or there is none), what it ended with, else 0 */
s32 DialogUpdateAndCheckBusy(void) {
    struct Dialogue *dialog = SysState.dialogue;

    if (dialog == NULL || dialog->text == NULL) return 1;
    if (dialogue_steps[dialog->step] != NULL) {
        dialog->flags |= 1;
        if (dialogue_steps[dialog->step]()) {
            dialog->step_started = 0;
            dialog->step++;
            dialog->substep = 0;
        }
        return 0;
    }
    dialog->flags &= ~1;
    return dialog->result;
}

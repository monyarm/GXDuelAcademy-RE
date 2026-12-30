#include "global.h"
#include "structs/SysState.h"
#include "structs/TextState.h"
#include "structs/Dialogue.h"

s32 RunTextFunction(void) {
    struct Dialogue *dialog = SysState.dialogue;

    if (dialog != NULL) {
        u16 done;
        s32 (*run)(u16) = dialog->functions[dialog->function - 1];

        if (run != NULL) done = run(dialog->function_arg);
        else done = 1;
        if (done == 1) {
            dialog->function = 0;
            dialog->function_arg = 0;
            if (*(const u8 *)dialog->text == '#')
                dialog->step = DIALOGUE_STEP_BEFORE(DIALOGUE_STEP_FORMAT_CODES);
            else dialog->step = DIALOGUE_STEP_BEFORE(DIALOGUE_STEP_FORMAT);
        }
        return done;
    }
}

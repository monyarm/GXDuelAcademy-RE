#include "global.h"
#include "structs/SysState.h"
#include "structs/TextState.h"
#include "structs/Dialogue.h"

/* runs the function a text asked for */
s32 F_080BD19C(void) {
    struct Dialogue *dialog = SysState.dialogue;

    if (dialog != NULL) {
        u16 done;
        s32 (*run)(u16) = dialog->unk_154[dialog->unk_190 - 1];

        if (run != NULL) done = run(dialog->unk_192);
        else done = 1;
        if (done == 1) {
            dialog->unk_190 = 0;
            dialog->unk_192 = 0;
            if (*(const u8 *)dialog->text == '#') dialog->step = 2;
            else dialog->step = 0;
        }
        return done;
    }
}

#include "global.h"
#include "structs/SysState.h"
#include "structs/TextState.h"
#include "structs/Unk1C8.h"

/* runs the function a text asked for */
s32 F_080BD19C(void) {
    struct Unk1C8 *dialog = SysState.unk_1C8;

    if (dialog != NULL) {
        u16 done;
        s32 (*run)(u16) = dialog->unk_154[dialog->unk_190 - 1];

        if (run != NULL) done = run(dialog->unk_192);
        else done = 1;
        if (done == 1) {
            dialog->unk_190 = 0;
            dialog->unk_192 = 0;
            if (*(const u8 *)dialog->text == '#') dialog->unk_14 = 2;
            else dialog->unk_14 = 0;
        }
        return done;
    }
}

#include "global.h"
#include "structs/SysState.h"
#include "structs/Unk1DC.h"
u32 SpreadExamChoices(void);
u32 F_080A3F08(void);
u32 F_080A4374(void);

u32 F_080A7588(void) {
    u32 done = 0;
    struct Unk1DC *screen = SysState.unk_1DC;

    switch (*((u8 *)screen + 0x10) >> 4) {
        case 2:
        case 3:
            switch (screen->unk_53E) {
                case 0:
                    if (SpreadExamChoices() == 1) screen->unk_53E++;
                    break;
                case 1:
                    F_080A3F08();
                    screen->unk_53E++;
                    break;
                default:
                    done = 1;
            }
            break;
        case 1:
            switch (screen->unk_53E) {
                case 0:
                    if (F_080A4374() == 1) screen->unk_53E++;
                    break;
                default:
                    screen->unk_4D2 = 20;
                    screen->unk_4D0 = 0;
                    done = 1;
            }
            break;
    }
    return done;
}

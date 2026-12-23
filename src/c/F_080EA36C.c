#include "global.h"
#include "structs/TimedDuelScreen.h"
void F_080E97B4(void);
s32 F_080EA540(void);
void F_080EAFB0(u32);
void F_080E99C0(void);
void F_080E9B30(void);
void F_080E9D84(void);
void F_080EA084(void);
s32 F_080EA5A4(void);

/* the puzzle's steps: slide in, .., slide out */
s32 F_080EA36C(void) {
    if (TimedDuelScreen.puzzle_open) {
        F_080E97B4();
    } else {
        switch (TimedDuelScreen.puzzle_step) {
            case 0:
                if (F_080EA540()) {
                    TimedDuelScreen.chosen_entry = 0;
                    TimedDuelScreen.puzzle_step = 1;
                    F_080EAFB0(1);
                } else {
                    F_080EAFB0(0);
                }
                break;
            case 1:
                F_080E99C0();
                break;
            case 2:
                F_080E9B30();
                break;
            case 3:
                F_080E9D84();
                break;
            case 4:
                F_080EA084();
                break;
            case 5:
                if (F_080EA5A4()) return 1;
                F_080EAFB0(0);
                break;
        }
    }
    return 0;
}

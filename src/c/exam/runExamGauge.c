#include "global.h"
#include "structs/SysState.h"
#include "structs/Unk1DC.h"

s32 Div(s32 a, s32 b);
void DrawExamTimeBar(void);
void ShowExamNumber(u32);
s32 ShowExamPictureStep(void);
s32 HideExamPictureStep(void);
s32 FreeExamPictureStep(void);

/* a room screen's gauge filling up over 30 frames; 1 at the end */
s32 RunExamGauge(void) {
    s32 done = 0;
    struct Unk1DC *screen = SysState.unk_1DC;

    if (!screen->unk_544_6) {
        ShowExamNumber((u8)screen->unk_C + 1);
        screen->unk_8 = 30;
        screen->unk_544_6 = 1;
    }
    switch (screen->unk_53E) {
        case 0:
            if (ShowExamPictureStep() == 1) {
                screen->unk_8 = 30;
                screen->unk_53E++;
            }
            break;
        case 1:
            if (--screen->unk_8 > 0) {
                s32 value = screen->unk_12;

                screen->unk_12 = value > Div((30 - screen->unk_8) * screen->unk_14, 30)
                                     ? screen->unk_12
                                     : Div((30 - screen->unk_8) * screen->unk_14, 30);
                DrawExamTimeBar();
                screen->unk_12 = value;
            } else {
                screen->unk_12 = screen->unk_14;
                screen->unk_544_7 = 1;
                screen->unk_53E++;
            }
            break;
        case 2:
            if (HideExamPictureStep() == 1) screen->unk_53E++;
            break;
        case 3:
            if (FreeExamPictureStep() != 1) break;
        default:
            done = 1;
            break;
    }
    return done;
}

#include "global.h"
#include "structs/SysState.h"
#include "structs/Unk1DC.h"

void FreeExamArrows(void);
void F_080A5D10(void);
s32 SpreadChoicePictures(void);
void FreeChoiceSprites(void);
void F_080A4160(void);
void InitExamMaps(void);
void F_080A50D0(void);
void ScrollExamPicture(void);
void ScrollExamPictureAround(void);

/* 1 once it is open */
s32 OpenExamScreen(void) {
    struct Unk1DC *state = SysState.unk_1DC;
    s32 done = 0;

    if (!state->unk_544_6) state->unk_544_6 = 1;
    switch (state->unk_53E) {
        case 0:
            if (state->unk_10_4 == 2 || state->unk_10_4 == 3) {
                FreeExamArrows();
                F_080A5D10();
            }
            state->unk_8 = 0;
            state->unk_53E++;
            break;
        case 1:
            if (state->unk_10_4 == 2 || state->unk_10_4 == 3) {
                if (SpreadChoicePictures() == 1) {
                    FreeChoiceSprites();
                    state->unk_53E++;
                }
            } else if (state->unk_10_4 == 1) {
                F_080A4160();
                state->unk_53E++;
            }
            break;
        case 2:
            InitExamMaps();
            F_080A50D0();
            state->unk_544_1 = 0;
            state->unk_53E++;
            break;
        default:
            done = 1;
            break;
    }
    if (state->unk_544_1) ScrollExamPicture();
    else ScrollExamPictureAround();
    return done;
}

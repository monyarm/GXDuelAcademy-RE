#include "global.h"
#include "structs/PdaScreen.h"
#include "structs/SaveData.h"
#include "game/save.h"

extern const u16 pda_slide_delays[];

/* moves the link page's entries together or apart by PdaScreen.slide_distance steps of `last`; 1 once they are there */
u16 SlidePda(u16 last) {
    switch (PdaScreen.slide) {
        case 0:
            if (++PdaScreen.slide_frames >= pda_slide_delays[SAVE_ANIMATION_SPEED]) {
                if (PdaScreen.slide_distance <= (SAVE_ANIMATION_SPEED + 1) / 4) {
                    PdaScreen.slide = 1;
                    PdaScreen.slide_distance = 0;
                    PdaScreen.slide_frames = 0;
                    return 1;
                }
                PdaScreen.slide_distance = PdaScreen.slide_distance - (((SAVE_ANIMATION_SPEED + 1) / 4) + 1);
                PdaScreen.slide_frames = 0;
            }
            break;
        case 2:
            if (++PdaScreen.slide_frames >= pda_slide_delays[SAVE_ANIMATION_SPEED]) {
                PdaScreen.slide_distance = PdaScreen.slide_distance + (((SAVE_ANIMATION_SPEED + 1) / 4) + 1);
                if (PdaScreen.slide_distance >= last) {
                    PdaScreen.slide = 3;
                    PdaScreen.slide_frames = 0;
                    return 1;
                }
                PdaScreen.slide_frames = 0;
            }
            break;
        case 1:
        case 3:
            return 1;
    }
    return 0;
}

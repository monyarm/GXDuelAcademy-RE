#include "global.h"
#include "structs/CardListScreen.h"

void DrawChosenCard(s32 x, s32 y, s32 current);
#define FRAME              CardListScreen.motion_frame
#define MOTION             CardListScreen.card_motion
#define SET_MOTION(motion) MOTION = (MOTION & ~CARD_MOTION_MASK) | (motion)

/* draws the chosen card where its motion (enum CardMotion) has taken it; 1 when a motion ends */
s32 AnimateChosenCard(void) {
    s32 x, y;

    switch (MOTION & CARD_MOTION_MASK) {
        case CARD_MOTION_COVER:
            FRAME++;
            x = FRAME * 10 + 472;
            y = FRAME * 5 + 92;
            DrawChosenCard(x, y, 1);
            DrawChosenCard(0, 112, 0);
            if (FRAME > 3u) {
                SET_MOTION(CARD_MOTION_SHOWN);
                FRAME = 0;
                return 1;
            }
            break;
        case CARD_MOTION_UNCOVER:
            FRAME++;
            x = 512 - FRAME * 10;
            y = 112 - FRAME * 5;
            DrawChosenCard(x, y, 0);
            DrawChosenCard(0, 112, 1);
            if (FRAME > 3u) {
                SET_MOTION(CARD_MOTION_SHOWN);
                FRAME = 0;
                return 1;
            }
            break;
        case CARD_MOTION_LEAVE:
            FRAME++;
            y = FRAME * 6 + 112;
            DrawChosenCard(0, y, 1);
            if (FRAME > 7u) {
                SET_MOTION(CARD_MOTION_HIDDEN);
                FRAME = 0;
                return 1;
            }
            break;
        case CARD_MOTION_ENTER:
            FRAME++;
            y = 160 - FRAME * 6;
            DrawChosenCard(0, y, 1);
            if (FRAME > 7u) {
                SET_MOTION(CARD_MOTION_SHOWN);
                FRAME = 0;
                return 1;
            }
            break;
        case CARD_MOTION_SHOWN:
            DrawChosenCard(0, 112, 1);
            break;
    }
    return 0;
}

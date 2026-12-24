#include "global.h"
#include "characters.h"
#include "game/gfx.h"
#include "game/objanime.h"
#include "structs/StudentRankingScreen.h"

/* draws the title and the arrow of the page shown */
void DrawRankingSprites(void) {
    s32 i;

    for (i = 0; i < 6; i++) AddOamEntry(24 + i * 32, 0x4080, 65 + i * 4);
    switch (StudentRankingScreen.step) {
        case 0:
            switch (StudentRankingScreen.substep) {
                case 0:
                    return;
                case 1:
                    ObjAnimeSetAnim(&StudentRankingScreen.scroll_arrow, (StudentRankingScreen.timer >> 2) + 2,
                                    0);
                    break;
                case 2:
                    if (StudentRankingScreen.rows > 15u) {
                        if (StudentRankingScreen.scroll_y != 0 &&
                            StudentRankingScreen.scroll_y < StudentRankingScreen.rows * 8 - 120)
                            ObjAnimeSetAnim(&StudentRankingScreen.scroll_arrow, 5, 0);
                        else if (StudentRankingScreen.scroll_y == 0)
                            ObjAnimeSetAnim(&StudentRankingScreen.scroll_arrow, 6, 0);
                        else ObjAnimeSetAnim(&StudentRankingScreen.scroll_arrow, 4, 0);
                    } else ObjAnimeSetAnim(&StudentRankingScreen.scroll_arrow, 3, 0);
                    break;
                case 3:
                case 4:
                    ObjAnimeSetAnim(&StudentRankingScreen.scroll_arrow, 3 - (StudentRankingScreen.timer >> 2),
                                    0);
                    break;
            }
            if (StudentRankingScreen.scroll_x == 0)
                ObjAnimeDraw(&StudentRankingScreen.scroll_arrow, SCREEN_POSITION(112, 144), 0, 0);
            break;
        case 1:
            ObjAnimeDraw(&StudentRankingScreen.scroll_arrow, SCREEN_POSITION(112, 144), 0, 0);
            break;
        case 2:
            ObjAnimeDraw(&StudentRankingScreen.scroll_arrow, SCREEN_POSITION(112, 144), 0, 0);
            break;
        case 3:
            ObjAnimeDraw(&StudentRankingScreen.page_arrow, SCREEN_POSITION(224, 144), 0, 0);
            break;
        case 4:
            ObjAnimeDraw(&StudentRankingScreen.page_arrow, SCREEN_POSITION(0, 144), 0, 0);
            break;
    }
}

/* a character's place in StudentRankingScreen.students, 0 for the others (unused) */
u32 GetRankedPlace(u16 character) {
    u32 place = 0;

    switch (character) {
        case 0:
        case CHARACTER_JADEN:
        case CHARACTER_SYRUS:
        case CHARACTER_CHUMLEY:
        case CHARACTER_BASTION:
        case CHARACTER_ALEXIS:
        case CHARACTER_CHAZZ:
        case CHARACTER_ZANE:
            place = character;
            break;
        case CHARACTER_JASMINE:
            place = 8;
            break;
        case CHARACTER_MINDY:
            place = 9;
            break;
        case CHARACTER_BRIER:
            place = 10;
            break;
        case CHARACTER_BEAUREGARD:
            place = 11;
            break;
        case CHARACTER_DAMON:
            place = 12;
            break;
        case CHARACTER_BLAIR:
        case CHARACTER_BLAIR_1:
            place = 13;
            break;
        case CHARACTER_GERARD:
            place = 14;
            break;
    }
    return place;
}

#include "global.h"
#include "audio_ids.h"
#include "game/objanime.h"
#include "structs/StudentRankingScreen.h"
#include "structs/SysState.h"

void DrawRankingSprites(void);
void DrawRankingScores(u16 row);
void PlaySfx(u32 id);

/* one frame of the ranking: Up and Down scroll the list, L and R change the page; 1 when it is left */
s32 RunStudentRanking(void) {
    DrawRankingSprites();
    switch (StudentRankingScreen.step) {
        case 0:
            switch (StudentRankingScreen.substep) {
                case 1:
                    if (++StudentRankingScreen.timer > 7) {
                        StudentRankingScreen.timer = 0;
                        StudentRankingScreen.substep++;
                    }
                    break;
                case 2:
                    if (SysState.keys_pressed & (KEY_A | KEY_B)) return 1;
                    if (SysState.keys_held & KEY_DOWN &&
                        StudentRankingScreen.scroll_y < StudentRankingScreen.rows * 8 - 120 &&
                        StudentRankingScreen.scroll_x == 0) {
                        StudentRankingScreen.step = 1;
                        StudentRankingScreen.scroll_y += 4;
                        REG_BG2VOFS = StudentRankingScreen.scroll_y;
                        REG_BG1VOFS = StudentRankingScreen.scroll_y;
                    }
                    if (SysState.keys_held & KEY_UP && StudentRankingScreen.scroll_y != 0 &&
                        StudentRankingScreen.scroll_x == 0) {
                        StudentRankingScreen.step = 2;
                        StudentRankingScreen.scroll_y -= 4;
                        REG_BG2VOFS = StudentRankingScreen.scroll_y;
                        REG_BG1VOFS = StudentRankingScreen.scroll_y;
                    }
                    if (SysState.keys_pressed & KEY_R) {
                        if (StudentRankingScreen.scroll_x == 0)
                            DrawRankingScores(StudentRankingScreen.scroll_y >> 3);
                        ObjAnimeSetAnim(&StudentRankingScreen.page_arrow, 1, 0);
                        StudentRankingScreen.substep = 3;
                        PlaySfx(SOUND_CURSOR);
                    }
                    if (SysState.keys_pressed & KEY_L) {
                        if (StudentRankingScreen.scroll_x == 0)
                            DrawRankingScores(StudentRankingScreen.scroll_y >> 3);
                        ObjAnimeSetAnim(&StudentRankingScreen.page_arrow, 0, 0);
                        StudentRankingScreen.substep = 4;
                        PlaySfx(SOUND_CURSOR);
                    }
                    break;
                case 3:
                case 4:
                    if (++StudentRankingScreen.timer > 7) {
                        StudentRankingScreen.timer = 0;
                        StudentRankingScreen.step = StudentRankingScreen.substep;
                        StudentRankingScreen.substep = 2;
                    }
                    break;
            }
            break;
        case 1:
            StudentRankingScreen.scroll_y += 4;
            REG_BG2VOFS = StudentRankingScreen.scroll_y;
            REG_BG1VOFS = StudentRankingScreen.scroll_y;
            if (StudentRankingScreen.scroll_y % 8 == 0) StudentRankingScreen.step = 0;
            return 0;
        case 2:
            StudentRankingScreen.scroll_y -= 4;
            REG_BG2VOFS = StudentRankingScreen.scroll_y;
            REG_BG1VOFS = StudentRankingScreen.scroll_y;
            if (StudentRankingScreen.scroll_y % 8 == 0) StudentRankingScreen.step = 0;
            return 0;
        case 3:
            StudentRankingScreen.scroll_x += 16;
            REG_BG1HOFS = StudentRankingScreen.scroll_x;
            REG_BG2HOFS = StudentRankingScreen.scroll_x;
            if (StudentRankingScreen.scroll_x % 256 == 0) {
                if (StudentRankingScreen.scroll_x == 0) StudentRankingScreen.substep = 1;
                StudentRankingScreen.step = 0;
            }
            break;
        case 4:
            StudentRankingScreen.scroll_x -= 16;
            REG_BG1HOFS = StudentRankingScreen.scroll_x;
            REG_BG2HOFS = StudentRankingScreen.scroll_x;
            if (StudentRankingScreen.scroll_x % 256 == 0) {
                if (StudentRankingScreen.scroll_x == 0) StudentRankingScreen.substep = 1;
                StudentRankingScreen.step = 0;
            }
            break;
    }
    return 0;
}

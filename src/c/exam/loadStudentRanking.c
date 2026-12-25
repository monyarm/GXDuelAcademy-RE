#include "global.h"
#include "structs/ObjAnime.h"
#include "audio_ids.h"
#include "game/bg.h"
#include "game/gfx.h"
#include "game/objanime.h"
#include "game/text.h"
#include "strings/system_string.h"
#include "structs/SaveData.h"
#include "structs/ScreenWork.h"
#include "structs/SpecialWin.h"
#include "structs/StudentRankingScreen.h"
#include "structs/SysState.h"
#include "structs/TextState.h"

extern const u8 bg_puzzle[], bg_puzzle_pal_0[], ui_system_debug_font_pal[], ui_puzzle_selector_arrows[],
    ui_puzzle_selector_arrows_pal[], ui_puzzle_selector_arrows_layout[];
extern const u16 bg_puzzle_map_0[], bg_puzzle_map_1[];
void BgResetOffsets(void);
void FadeScreenToBlack(void);
void ClearSprites(void *map);
void CopyScreenMap(void *cells, const void *map, u32 size, u32 bank, u32 first_tile);
u32 GetRankedCharacter(u16 place);
void RankStudents(u16 *scores, s32 count);
s32 DrawRankingList(void);
void LoadRankingScores(u16 written, u16 skill, u16 practical);
void DrawRankingScores(u16 row);
void PlayMusic(u32 song);

s32 LoadStudentRanking(void) {
    u16 scores[STUDENT_COUNT];
    s32 i, player_row, x;
    s32 done = 1;

    FastClearMemory(&StudentRankingScreen, sizeof(StudentRankingScreen));
    SetTextCanvas(&SpecialWinScreen);
    ClearSprites(&ScreenWork);
    FastClearMemory(&VRAM, 0x400);
    FastClearMemory(BG_TILE_ADDRESS(2, 0x180), 0xA000);
    BgResetOffsets();
    FadeScreenToBlack();
    REG_DISPCNT = 0;
    SysState.unk_174 = done;
    REG_BG0CNT = BGCNT_PRIO(0) | BGCNT_CHARBASE(0) | BGCNT_SCREENBASE(31);
    REG_BG1CNT = BGCNT_PRIO(1) | BGCNT_CHARBASE(0) | BGCNT_SCREENBASE(22) | BGCNT_REG_64x64;
    REG_BG2CNT = BGCNT_PRIO(2) | BGCNT_CHARBASE(0) | BGCNT_SCREENBASE(26) | BGCNT_REG_64x64;
    REG_BG3CNT = BGCNT_PRIO(3) | BGCNT_CHARBASE(0) | BGCNT_SCREENBASE(30);
    LoadDataInWordChuncks(BG_TILE_ADDRESS(0, 1), bg_puzzle, 48 * 32);
    LoadDataInWordChuncks(&PLTT, ui_system_debug_font_pal, 32);
    LoadDataInWordChuncks(BG_PALETTE(1), bg_puzzle_pal_0, 32);
    LoadTiles2D(OBJ_TILE_ADDRESS(1), ui_puzzle_selector_arrows, 16, 2);
    LoadDataInWordChuncks(&OBJ_PLTT, ui_system_debug_font_pal, 32);
    LoadDataInWordChuncks(OBJ_PALETTE(1), ui_puzzle_selector_arrows_pal, 32);
    CopyScreenMap(BG_MAP(31), bg_puzzle_map_0, 0x141E, 1, 0);
    CopyScreenMap(BG_MAP(30), bg_puzzle_map_1, 0x141E, 1, 0);
    {
        struct ObjAnime *page_arrow = &StudentRankingScreen.page_arrow;
        struct ObjAnime *scroll_arrow;

        ObjAnimeInit(page_arrow, ui_puzzle_selector_arrows_layout, 1 << 16 | 1, 1);
        scroll_arrow = &StudentRankingScreen.scroll_arrow;
        ObjAnimeInit(scroll_arrow, ui_puzzle_selector_arrows_layout, 1 << 16 | 1, 1);
        scroll_arrow->tiles_2d = 1;
        ObjAnimeSetAnim(scroll_arrow, 0, 0);
        page_arrow->tiles_2d = 1;
        ObjAnimeSetAnim(page_arrow, 0, 0);
    }
    StudentRankingScreen.known = done;
    for (i = 1; i < NAMED_STUDENTS; i++) {
        if (SaveData.characters[(u16)GetRankedCharacter(i)].met) StudentRankingScreen.known |= 1 << i;
    }
    StudentRankingScreen.students[0].character = 0;
    StudentRankingScreen.students[0].score =
        SysState.written_exam_correct * 10 + SysState.timed_duel_score + SysState.practical_exam_grade;
    StudentRankingScreen.students[0].rank = 0;
    RankStudents(scores, STUDENT_COUNT);
    player_row = DrawRankingList();
    LoadRankingScores(SysState.written_exam_correct * 10, SysState.timed_duel_score,
                      SysState.practical_exam_grade);
    DrawRankingScores(0);
    InitTextCanvas(24, 2);
    TextState.large = 1;
    SELECT_FONT_GLYPHS();
    x = GetTextWidth(str_test_results);
    x = (192 - x) / 2;
    DrawText(x, 4, 8 << 4 | TEXT_WHITE, str_test_results);
    CopyTextToObj(OBJ_TILE_ADDRESS(0x41), 0);
    REG_DISPCNT |= DISPCNT_BG0 | DISPCNT_BG1 | DISPCNT_BG2 | DISPCNT_BG3 | DISPCNT_OBJ;
    if (StudentRankingScreen.rows > 15u && player_row > 8) {
        s32 top = (player_row - 8) * 8;

        if (top > StudentRankingScreen.rows * 8 - 120) {
            StudentRankingScreen.scroll_y = StudentRankingScreen.rows * 8 - 120;
            REG_BG2VOFS = StudentRankingScreen.scroll_y;
            REG_BG1VOFS = StudentRankingScreen.scroll_y;
        } else {
            StudentRankingScreen.scroll_y = top;
            REG_BG2VOFS = StudentRankingScreen.scroll_y;
            REG_BG1VOFS = StudentRankingScreen.scroll_y;
        }
    }
    if (SysState.written_exam_correct * 10 + SysState.timed_duel_score + SysState.practical_exam_grade >= 300)
        PlayMusic(MUSIC_EXAM_RESULT_GOOD);
    else PlayMusic(MUSIC_EXAM_RESULT_POOR);
    return 1;
}

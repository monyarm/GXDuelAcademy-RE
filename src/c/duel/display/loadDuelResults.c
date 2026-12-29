#include "global.h"
#include "sheets.h"
#include "structs/ObjAnime.h"
#include "game/gfx.h"
#include "game/objanime.h"
#include "strings/system_string.h"
#include "structs/DuelEndScreen.h"
#include "structs/ScreenWork.h"
#include "structs/SpecialWin.h"
#include "structs/SysState.h"

extern const u8 bg_menu_b_pal_0[], ui_system_debug_font_pal[], ui_duel_number_glyphs_pal_token[],
    ui_scroll_arrows_layout[];
extern const u16 bg_menu_b_map_0[], bg_menu_b_map_1[], bg_menu_b_map_2[];
void FastClearMemory(void *dst, u32 size);
void BgResetOffsets(void);
void FadeScreenToBlack(void);
void *SetTextCanvas(void *pixels);
void ClearSprites(void *sprites);
void CopyScreenMap(u16 *map, const u16 *cells, u16 size, u8 bank, u16 first_tile);
void DrawResultTitle(const char *text);
s32 CalculateDP(void);
s32 DrawMidDuelProgress(void);
s32 DrawTimedDuelResults(void);
s32 DrawPracticalExamGrade(void);
s32 DrawPracticalExamResult(void);

/* the results after a duel, or (final 0) those so far of a match or an exam */
s32 LoadDuelResults(u16 final) {
    struct ObjAnime *arrow;

    FastClearMemory(&DuelEndScreen, sizeof(DuelEndScreen));
    FastClearMemory(&VRAM, 0x2000);
    BgResetOffsets();
    FadeScreenToBlack();
    SetTextCanvas(&SpecialWinScreen);
    ClearSprites(&ScreenWork);
    DuelEndScreen.final = final;
    REG_DISPCNT = 0;
    SysState.gfx_flags = GFX_SPRITES;
    REG_BG0CNT = BGCNT_PRIO(0) | BGCNT_CHARBASE(1) | BGCNT_SCREENBASE(0);
    REG_BG1CNT = BGCNT_PRIO(1) | BGCNT_CHARBASE(1) | BGCNT_SCREENBASE(1);
    REG_BG2CNT = BGCNT_PRIO(2) | BGCNT_CHARBASE(2) | BGCNT_SCREENBASE(2) | BGCNT_REG_32x64;
    REG_BG3CNT = BGCNT_PRIO(3) | BGCNT_CHARBASE(1) | BGCNT_SCREENBASE(4);
    LOAD_PALETTES(BG_PALETTE(1), bg_menu_b_pal_0, 1);
    LOAD_PALETTES(BG_PALETTE(0), ui_system_debug_font_pal, 1);
    *BG_COLOR(4) = 0;
    LOAD_PALETTES(OBJ_PALETTE(1), ui_duel_number_glyphs_pal_token, 1);
    LOAD_TILES(BG_TILE_ADDRESS(1, 1), bg_menu_b);
    LOAD_SHEET(OBJ_TILE_ADDRESS(2), ui_scroll_arrows);
    FastClearMemory(BG_TILE_ADDRESS(2, 0), 32);
    CopyScreenMap((u16 *)BG_MAP(4), bg_menu_b_map_1, 0x141E, 1, 0);
    CopyScreenMap((u16 *)BG_MAP(1), final ? bg_menu_b_map_2 : bg_menu_b_map_0, 0x141E, 1, 0);
    switch (SysState.duel_kind) {
        case DUEL_KIND_CHARACTER:
            if (final) {
                DrawResultTitle(str_duel_results);
                DuelEndScreen.height = CalculateDP();
            } else {
                DrawResultTitle(str_mid_duel_progress);
                DuelEndScreen.height = DrawMidDuelProgress();
            }
            break;
        case DUEL_KIND_POOL:
            DrawResultTitle(str_timed_duel_results);
            DuelEndScreen.height = DrawTimedDuelResults();
            break;
        case DUEL_KIND_EXAM:
            if (final) {
                DrawResultTitle(str_practical_exam_decision);
                DuelEndScreen.height = DrawPracticalExamGrade();
            } else {
                DrawResultTitle(str_practical_exam_progress);
                DuelEndScreen.height = DrawPracticalExamResult();
            }
            break;
    }
    arrow = &DuelEndScreen.arrow;
    ObjAnimeInit(arrow, ui_scroll_arrows_layout, OBJ_TILE_PALETTE(2, 1), 1);
    arrow->tiles_2d = 1;
    DuelEndScreen.scroll = DuelEndScreen.final ? 56 : 24;
    {
        vu16 *offset = &REG_BG2VOFS;
        u16 scroll = DuelEndScreen.scroll;

        *offset = -scroll;
    }
    REG_WIN0H = WINDOW_RANGE(0, 240);
    REG_WIN0V = final ? WINDOW_RANGE(0, 54) : WINDOW_RANGE(0, 15);
    REG_WININ = WINCNT_BG0 | WINCNT_BG1 | WINCNT_BG3 | WINCNT_BLD;
    REG_WINOUT = WINCNT_ALL | WINCNT_BLD;
    REG_DISPCNT |= DISPCNT_BG0 | DISPCNT_BG1 | DISPCNT_BG2 | DISPCNT_BG3 | DISPCNT_OBJ | DISPCNT_WIN0;
    return 1;
}

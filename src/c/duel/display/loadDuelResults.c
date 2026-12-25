#include "global.h"
#include "structs/ObjAnime.h"
#include "game/gfx.h"
#include "game/objanime.h"
#include "strings/system_string.h"
#include "structs/DuelEndScreen.h"
#include "structs/ScreenWork.h"
#include "structs/SpecialWin.h"
#include "structs/SysState.h"

extern const u8 bg_menu_b_pal_0[], ui_system_debug_font_pal[], ui_duel_number_glyphs_pal_token[], bg_menu_b[],
    ui_scroll_arrows[], ui_scroll_arrows_layout[];
extern const u16 bg_menu_b_map_0[], bg_menu_b_map_1[], bg_menu_b_map_2[];
void FastClearMemory(void *dst, u32 size);
void BgResetOffsets(void);
void FadeScreenToBlack(void);
void *SetTextCanvas(void *pixels);
void ClearSprites(void *sprites);
void CopyScreenMap(u16 *map, const u16 *cells, u16 size, u8 bank, u16 first_tile);
void DrawResultTitle(const char *text);
s32 CalculateDP(void);
s32 F_0808A4F8(void);
s32 F_0808B51C(void);
s32 F_0808A45C(void);
s32 F_0808A444(void);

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
    SysState.unk_174 = 1;
    REG_BG0CNT = 4;
    REG_BG1CNT = 0x105;
    REG_BG2CNT = 0x820A;
    REG_BG3CNT = 0x407;
    LoadDataInWordChuncks((u8 *)&PLTT + 32, bg_menu_b_pal_0, 32);
    LoadDataInWordChuncks(&PLTT, ui_system_debug_font_pal, 32);
    *(u16 *)((u8 *)&PLTT + 8) = 0;
    LoadDataInWordChuncks((u8 *)&OBJ_PLTT + 32, ui_duel_number_glyphs_pal_token, 32);
    LoadDataInWordChuncks((u8 *)&VRAM + 0x4020, bg_menu_b, 0x9E0);
    LoadTiles2D(OBJ_TILE_ADDRESS(2), ui_scroll_arrows, 2, 1);
    FastClearMemory((u8 *)&VRAM + 0x8000, 32);
    CopyScreenMap((u16 *)((u8 *)&VRAM + 0x2000), bg_menu_b_map_1, 0x141E, 1, 0);
    CopyScreenMap((u16 *)((u8 *)&VRAM + 0x800), final ? bg_menu_b_map_2 : bg_menu_b_map_0, 0x141E, 1, 0);
    switch (SysState.duel_kind) {
        case DUEL_KIND_CHARACTER:
            if (final) {
                DrawResultTitle(str_duel_results);
                DuelEndScreen.height = CalculateDP();
            } else {
                DrawResultTitle(str_mid_duel_progress);
                DuelEndScreen.height = F_0808A4F8();
            }
            break;
        case DUEL_KIND_POOL:
            DrawResultTitle(str_timed_duel_results);
            DuelEndScreen.height = F_0808B51C();
            break;
        case DUEL_KIND_EXAM:
            if (final) {
                DrawResultTitle(str_practical_exam_decision);
                DuelEndScreen.height = F_0808A45C();
            } else {
                DrawResultTitle(str_practical_exam_progress);
                DuelEndScreen.height = F_0808A444();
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
    REG_WININ = 0x2B;
    REG_WINOUT = 0x3F;
    REG_DISPCNT |= DISPCNT_BG0 | DISPCNT_BG1 | DISPCNT_BG2 | DISPCNT_BG3 | DISPCNT_OBJ | DISPCNT_WIN0;
    return 1;
}

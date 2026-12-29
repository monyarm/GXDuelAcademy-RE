#include "global.h"
#include "audio_ids.h"
#include "sheets.h"
#include "structs/ObjAnime.h"
#include "game/bg.h"
#include "game/gfx.h"
#include "game/objanime.h"
#include "structs/EndingScreen.h"
#include "structs/ScreenWork.h"
#include "structs/SysState.h"

extern u8 SpecialWinScreen[];
extern const void *const scene_card_rotation_hero_signal[];
extern const u8 ui_system_debug_font_pal[], sprites_winged_kuriboh_pal[];
extern const u8 sprites_winged_kuriboh_layout[];
void SetTextCanvas(void *canvas);
void ClearSprites(void *sprites);
void BgResetOffsets(void);
void FadeScreenToBlack(void);
void ShuffleEndingCards(u8 *out);
void DrawPictureOnScreen(u32 bg_tile, u32 color, u32 tile, const void *scene, u32 screen);
void PlayMusic(enum Music song);

s32 LoadEndingCard(void) {
    SetTextCanvas(SpecialWinScreen);
    ClearSprites(&ScreenWork);
    FastClearMemory(&VRAM, 0x400);
    FastClearMemory(BG_TILE_ADDRESS(2, 0), 0x400);
    FastClearMemory(BG_MAP(29), 0x1800);
    SysState.vblank_callback = NULL;
    BgResetOffsets();
    FadeScreenToBlack();
    REG_DISPCNT = 0;
    SysState.gfx_flags = GFX_SPRITES;
    REG_BG0CNT = BGCNT_PRIO(0) | BGCNT_CHARBASE(2) | BGCNT_SCREENBASE(31);
    REG_BG2CNT = BGCNT_PRIO(1) | BGCNT_CHARBASE(0) | BGCNT_SCREENBASE(29);
    REG_BG3CNT = BGCNT_PRIO(2) | BGCNT_CHARBASE(0) | BGCNT_SCREENBASE(30);
    LOAD_PALETTES(BG_PALETTE(0), ui_system_debug_font_pal, 1);
    REG_DISPCNT = DISPCNT_BG0 | DISPCNT_BG3;
    ShuffleEndingCards(EndingScreen.order);
    DrawPictureOnScreen(71, 16, 1, scene_card_rotation_hero_signal[0], 0x1E00);
    LOAD_PALETTES(OBJ_PALETTE(0), sprites_winged_kuriboh_pal, 2);
    LOAD_SHEET_ROWS(OBJ_TILE_ADDRESS(0x20), sprites_winged_kuriboh, 0, 16);
    LOAD_SHEET_ROWS(OBJ_TILE_ADDRESS(0x30), sprites_winged_kuriboh, 16, 16);
    {
        struct ObjAnime *kuriboh = &EndingScreen.objects[0];

        ObjAnimeInit(kuriboh, sprites_winged_kuriboh_layout, OBJ_TILE_PALETTE(32, 0), 1);
        kuriboh->tiles_2d = 1;
        ObjAnimeSetAnim(kuriboh, 0, 0);
    }
    {
        struct ObjAnime *kuriboh = &EndingScreen.objects[1];

        ObjAnimeInit(kuriboh, sprites_winged_kuriboh_layout, OBJ_TILE_PALETTE(32, 1), 1);
        kuriboh->tiles_2d = 1;
        ObjAnimeSetAnim(kuriboh, 4, 1);
    }
    PlayMusic(MUSIC_CREDITS);
    return 1;
}

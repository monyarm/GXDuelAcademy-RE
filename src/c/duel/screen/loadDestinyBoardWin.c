#include "global.h"
#include "sheets.h"
#include "structs/ObjAnime.h"
#include "audio_ids.h"
#include "game/gfx.h"
#include "game/objanime.h"
#include "structs/SpecialWin.h"
#include "structs/SysState.h"

extern const u16 scene_destiny_board[], scene_explosion[];
extern const u8 destiny_board_palette_steps[], sprites_destiny_board_letters_pal[],
    sprites_destiny_board_letters_layout[], sprites_destiny_board_effects_layout[];
void FadeScreenToBlack(void);
u16 DrawPicture(u16 map, u16 color, u16 tile, const u16 *picture);
void PlayMusic(enum Music music);

void LoadDestinyBoardWin(void) {
    struct ObjAnime *effect;
    u16 tile;
    s32 i;
    s32 on = 1;

    FadeScreenToBlack();
    REG_DISPCNT = 0;
    SysState.gfx_flags = on;
    REG_BG0CNT = BGCNT_PRIO(1) | BGCNT_CHARBASE(1) | BGCNT_SCREENBASE(0);
    REG_BG1CNT = BGCNT_PRIO(2) | BGCNT_CHARBASE(1) | BGCNT_SCREENBASE(1);
    tile = DrawPicture(0, 16, 1, scene_destiny_board) + 1;
    DrawPicture(0x400, 32, tile, scene_explosion);
    /* a mistake of the original: this is the color at that place, not its address */
    LOAD_PALETTES((void *)*(u16 *)BG_PALETTE(2), destiny_board_palette_steps, 8);
    LOAD_PALETTES(OBJ_PALETTE(10), sprites_destiny_board_letters_pal, 1);
    LOAD_SHEET(OBJ_TILE_ADDRESS(0), sprites_destiny_board_letters);
    LOAD_SHEET(OBJ_TILE_ADDRESS(0x10), sprites_destiny_board_letters_part2);
    LOAD_SHEET(OBJ_TILE_ADDRESS(0x200), sprites_destiny_board_effects);
    LOAD_SHEET(OBJ_TILE_ADDRESS(0x210), sprites_destiny_board_effects_part2);
    for (i = 0; i <= 4; i++) {
        ObjAnimeInit(GetWinLetter(i), sprites_destiny_board_letters_layout, OBJ_TILE_PALETTE(0, 10), 1);
        GetWinLetter(i)->tiles_2d = 1;
        ObjAnimeSetAnim(GetWinLetter(i), i + 6, 0);
    }
    effect = SpecialWinScreen.effects;
    ObjAnimeInit(effect, sprites_destiny_board_effects_layout, OBJ_TILE_PALETTE(0x200, 10), 1);
    effect->tiles_2d = 1;
    ObjAnimeSetAnim(effect, 0, 0);
    REG_BG0VOFS = -64;
    *BG_COLOR(0) = 0;
    SpecialWinScreen.step = 0;
    SpecialWinScreen.substep = 0;
    SpecialWinScreen.frames = 0;
    REG_DISPCNT = DISPCNT_BG0 | DISPCNT_OBJ;
    PlayMusic(MUSIC_DESTINY_BOARD_WIN);
}

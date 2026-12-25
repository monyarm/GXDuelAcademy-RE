#include "global.h"
#include "structs/SpriteLayout.h"
#include "audio_ids.h"
#include "game/gfx.h"
#include "game/objanime.h"
#include "structs/SpecialWin.h"

extern const u8 sprites_destiny_board_letters_pal[];
extern const u8 sprites_destiny_board_letters[];
extern const u8 sprites_destiny_board_letters_part2[];
extern const struct SpriteLayout sprites_destiny_board_letters_layout[];
void PlayMusic(u32 song);

/* a letter of the Destiny Board burns into its place, the fifth one with the win's music; 1 at the end */
u16 ShowDestinyBoardLetter(u16 letter) {
    switch (SpecialWinScreen.step) {
        case 0:
            LoadDataInWordChuncks(OBJ_PALETTE(10), sprites_destiny_board_letters_pal, 32);
            LoadTiles2D(OBJ_TILE_ADDRESS(0x200), sprites_destiny_board_letters, 16, 16);
            LoadTiles2D(OBJ_TILE_ADDRESS(0x210), sprites_destiny_board_letters_part2, 16, 16);
            ObjAnimeInit(&SpecialWinScreen.effects[0], sprites_destiny_board_letters_layout,
                         OBJ_TILE_PALETTE(0x200, 10), 1);
            GetWinEffect(0)->tiles_2d = 1;
            ObjAnimeSetAnim(&SpecialWinScreen.effects[0], 0, 0);
            REG_BLDCNT = BLDCNT_BLACK | BLDCNT_TOP(BLDCNT_BG1 | BLDCNT_BG2 | BLDCNT_BG3);
            REG_BLDY = 0;
            if (letter == 5) PlayMusic(MUSIC_DESTINY_BOARD_WIN);
            SpecialWinScreen.step++;
            return 0;
        case 1:
            REG_BLDY = SpecialWinScreen.substep++;
            if (SpecialWinScreen.substep > 8u) {
                if (letter != 5) PlaySfx(SOUND_DESTINY_BOARD_LETTER);
                SpecialWinScreen.substep = 0;
                SpecialWinScreen.step++;
            }
            return 0;
        case 2:
            ObjAnimeDraw(&SpecialWinScreen.effects[0], SCREEN_POSITION(88, 32), 0, 0);
            if (!ObjAnimeUpdate(&SpecialWinScreen.effects[0])) {
                ObjAnimeSetAnim(&SpecialWinScreen.effects[0], letter, 1);
                SpecialWinScreen.step++;
            }
            return 0;
        case 3:
            ObjAnimeDraw(&SpecialWinScreen.effects[0], SCREEN_POSITION(88, 32), 0, 0);
            ObjAnimeUpdate(&SpecialWinScreen.effects[0]);
            if (SpecialWinScreen.substep++ > 64u) {
                SpecialWinScreen.substep = 0;
                SpecialWinScreen.step++;
                if (letter == 5) SpecialWinScreen.step++;
            }
            return 0;
        case 4:
            REG_BLDY = 8 - SpecialWinScreen.substep++;
            if (SpecialWinScreen.substep > 8u) return 1;
            return 0;
        case 5:
            REG_BLDCNT = BLDCNT_BLACK | BLDCNT_TOP(BLDCNT_ALL | BLDCNT_BACKDROP);
            REG_BLDY = SpecialWinScreen.substep++ + 8;
            ObjAnimeDraw(&SpecialWinScreen.effects[0], SCREEN_POSITION(88, 32), 0, 0);
            ObjAnimeUpdate(&SpecialWinScreen.effects[0]);
            if (SpecialWinScreen.substep > 23u) {
                SpecialWinScreen.substep = 0;
                SpecialWinScreen.step++;
            }
            return 0;
    }
    return 1;
}

#include "global.h"
#include "game/gfx.h"
#include "game/objanime.h"
#include "structs/SpecialWin.h"
#include "structs/SysState.h"

extern const u8 destiny_board_palette_steps[];
void CycleDestinyBoardColors(void);
s32 FadeInFromWhite(s32 speed);
s32 FadeOutToWhite(u32 speed);
void FadeOutMusic(void);

#define DRAW_LETTER(i, x, y, priority) ObjAnimeDraw(GetWinLetter(i), SCREEN_POSITION(x, y), 0, priority)
/* the letters in their places */
#define F()       DRAW_LETTER(0, 503, 51, 0)
#define I()       DRAW_LETTER(1, 38, 27, 1)
#define N()       DRAW_LETTER(2, 88, 16, 2)
#define A()       DRAW_LETTER(3, 138, 27, 1)
#define L()       DRAW_LETTER(4, 185, 51, 0)
#define UPDATE(i) ObjAnimeUpdate(GetWinLetter(i))

#define END_ARRIVAL(i)                              \
    if (!UPDATE(i)) {                               \
        ObjAnimeSetAnim(GetWinLetter(i), i + 1, 1); \
        NEXT_PICTURE();                             \
    }                                               \
    return 0
#define WAIT()                                           \
    if (SpecialWinScreen.substep++ > 64) NEXT_PICTURE(); \
    return 0

/* 1 at the end or once B is pressed */
s32 RunDestinyBoardWin(void) {
    if (SysState.keys_pressed & KEY_B) {
        FadeOutMusic();
        return 1;
    }
    if (SpecialWinScreen.step > 2) CycleDestinyBoardColors();
    switch (SpecialWinScreen.step) {
        case 0:
            REG_BG0VOFS = SpecialWinScreen.substep++ * 4 - 64;
            if (SpecialWinScreen.substep > 16) {
                REG_BLDCNT = BLDCNT_BLACK | BLDCNT_TOP(BLDCNT_BG1);
                REG_BLDY = 16;
                REG_DISPCNT |= DISPCNT_BG1;
                NEXT_PICTURE();
            }
            return 0;
        case 1:
            LoadDataInWordChuncks(BG_PALETTE(1),
                                  destiny_board_palette_steps + 0x100 + SpecialWinScreen.substep++ * 32, 32);
            REG_BLDY = 16 - SpecialWinScreen.substep;
            if (SpecialWinScreen.substep > 15) NEXT_PICTURE();
            return 0;
        case 2:
            LoadDataInWordChuncks(
                BG_PALETTE(1), destiny_board_palette_steps + 0x100 + (15 - SpecialWinScreen.substep++) * 32,
                32);
            if (SpecialWinScreen.substep > 15) NEXT_PICTURE();
            return 0;
        case 3:
            ObjAnimeDraw(GetWinEffect(0), 0, 0, 0);
            if (!ObjAnimeUpdate(GetWinEffect(0))) NEXT_PICTURE();
            return 0;
        case 4:
            WAIT();
        case 5:
            F();
            END_ARRIVAL(0);
        case 6:
            F();
            UPDATE(0);
            WAIT();
        case 7:
            F();
            UPDATE(0);
            I();
            END_ARRIVAL(1);
        case 8:
            F();
            UPDATE(0);
            I();
            UPDATE(1);
            WAIT();
        case 9:
            F();
            UPDATE(0);
            I();
            UPDATE(1);
            N();
            END_ARRIVAL(2);
        case 10:
            F();
            UPDATE(0);
            I();
            UPDATE(1);
            N();
            UPDATE(2);
            WAIT();
        case 11:
            F();
            UPDATE(0);
            I();
            UPDATE(1);
            N();
            UPDATE(2);
            A();
            END_ARRIVAL(3);
        case 12:
            F();
            UPDATE(0);
            I();
            UPDATE(1);
            N();
            UPDATE(2);
            A();
            UPDATE(3);
            WAIT();
        case 13:
            F();
            UPDATE(0);
            I();
            UPDATE(1);
            N();
            UPDATE(2);
            A();
            UPDATE(3);
            L();
            END_ARRIVAL(4);
        case 14:
            F();
            UPDATE(0);
            I();
            UPDATE(1);
            N();
            UPDATE(2);
            A();
            UPDATE(3);
            L();
            UPDATE(4);
            WAIT();
        case 15:
            F();
            UPDATE(0);
            I();
            UPDATE(1);
            N();
            UPDATE(2);
            A();
            UPDATE(3);
            L();
            UPDATE(4);
            if (FadeOutToWhite(1)) {
                NEXT_PICTURE();
                REG_DISPCNT = 0;
            }
            return 0;
    }
    FadeOutMusic();
    return (u16)FadeInFromWhite(1);
}

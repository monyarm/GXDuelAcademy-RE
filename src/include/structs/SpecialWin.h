#ifndef SPECIAL_WIN_H
#define SPECIAL_WIN_H

enum SpecialWinKind
{
    WIN_EXODIA,
    WIN_DESTINY_BOARD,
    WIN_FINAL_COUNTDOWN
};

/* the display of a win that is not by Life Points */
struct SpecialWin
{
    enum SpecialWinKind kind:4;
    u16 step:8;
    u32 substep:8;
    u16 frames:8 __attribute__((packed));
    u16 unk_2_12:4;
    u8 unk_4[0x90];
};
ASSERT_SIZE(SpecialWin, 0x94);

extern struct SpecialWin SpecialWinScreen;

#endif

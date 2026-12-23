#include "global.h"
#include "structs/TextState.h"
#include "game/text.h"
struct S8
{
    u16 a, b, c, d;
};
struct SX
{
    u8 p[8];
    struct S8 e[8];
};
extern struct SX StudentRankingScreen;
void F_080C9FCC(u16 a, u16 b, u16 c, u16 d, u16 e) {
    InitTextCanvas(24, 2);
    TextState.large = 1;
    SELECT_FONT_GLYPHS();
    F_080E08DC(14, 3, 8 << 4 | 7, a);
    F_080E08DC(47, 3, 8 << 4 | 7, b);
    DrawText(66, 2, 8 << 4 | 7, LoadDuelistFullName(StudentRankingScreen.e[e].a));
    CopyTextToBg((u8 *)&VRAM + d * 32, 0);
    F_080C9D34(c, 0x218, (u8 *)&VRAM + 0xB006, d);
}

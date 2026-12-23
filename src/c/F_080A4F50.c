#include "global.h"
#include "structs/TextState.h"
#include "game/text.h"
#include "structs/SysState.h"
struct Q
{
    u8 p[0x4C];
    u16 w;
    u16 x;
    u16 t;
    u16 y;
    u16 r;
    u16 z;
    char text[1];
};
struct SS
{
    u8 p[0x1DC];
    struct Q *q;
};
void F_080A4F50(void) {
    struct Q *q = ((struct SS *)&SysState)->q;
    const u8 *text = (const u8 *)q->text;
    u8 *out = TextState.pixels;
    REG_DISPCNT &= ~0x100;
    TextState.large = 1;
    TextState.wrap = 1;
    SELECT_FONT_GLYPHS();
    InitTextCanvas(224, 2);
    DrawText(0, 4, TEXT_UNREAD | 1 << 4 | 7, text);
    CopyTextToBg((u8 *)&VRAM + 0x20, 0);
    while (*text) {
        if (*text == '@') text += 2;
        else *out++ = *text++;
    }
    q->w = (GetTextWidth(TextState.pixels) + 7) >> 3;
    q->x = 0;
    q->t = 30;
    q->y = 0;
    q->z = 0;
}

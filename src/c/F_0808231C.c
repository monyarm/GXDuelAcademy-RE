#include "global.h"

struct S
{
    u32 a:4;
    u32 b:8;
    u32 c:8;
    u32 d:12;
};
extern struct S SpecialWinScreen;
void F_0808231C(void) {
    SpecialWinScreen.b = 0;
    SpecialWinScreen.c = 0;
}

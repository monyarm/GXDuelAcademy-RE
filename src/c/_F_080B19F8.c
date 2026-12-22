#include "global.h"
#include "structs/CardListScreen.h"
struct O
{
    u8 pad[0x1821];
    u8 a:2;
    u8 b:4;
    u8 c:2;
};
u32 F_080B19F8(void) {
    struct O *p = (struct O *)&CardListScreen;
    if (p->b < 3) return p->b + 1;
    return 0;
}

#include "global.h"
#include "structs/CardListScreen.h"
void F_080B2508(u32, u32, u32, u32);
struct S
{
    u8 pad[0x1818];
    u8 a:1;
    u8 b:5;
    u8 c:2;
};
u32 F_08087420(void) {
    struct S *p = (struct S *)&CardListScreen;
    u32 v = p->b;
    if (v == 0) {
        F_080B2508(12, 0, 0, 0);
        return 1;
    }
    return 0;
}

#include "global.h"
#include "structs/RoomState.h"
struct O
{
    u8 pad[0x154];
    u8 a:1;
    u8 b:1;
    u8 c:5;
    u8 d:1;
};
void F_0809E254(void) {
    struct O *p = (struct O *)&RoomState;
    u32 i;
    u16 *q = (u16 *)((u8 *)&RoomState + 20);
    p->b = 0;
    p->d = 0;
    for (i = 0; i < 8; i++) q[i] = 0;
}

#include "global.h"
/* Duplicate of EventGoto (unused event opcodes 15 and 17). */
#include "structs/RoomState.h"

struct B
{
    u8 a:2;
    u8 b:1;
    u8 c:5;
};
struct R
{
    u8 pad[12];
    s32 c;
    u8 pad2[340 - 16];
    struct B b;
};
s32 EventGoto2(u16 *a0) {
    ((struct R *)&RoomState)->c = GetEventScript(*a0);
    ((struct R *)&RoomState)->b.b = 1;
    return 1;
}

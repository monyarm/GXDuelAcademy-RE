#include "global.h"
#include "structs/SaveData.h"

extern u8 UnkRam_0200A220[];

struct W
{
    u8 pad[8];
    u8 a:2;
    u8 b:1;
    u8 c:5;
};

void RestoreAnimationOptions(void) {
    struct SaveCard *c = &SaveData.cards[0];
    struct W *w = (struct W *)UnkRam_0200A220;

    c->animation_speed = w->a;
    c->unk_0_6 = w->b;
}

#include "global.h"

struct Struct0
{
    u8 field_0;
    u8 field_1;
    s32 field_4;
    u16 field_8;
    u16 field_10;
};
void AnnounceMove(struct Struct0 *a0) {
    DuelistAnnouncingMove(a0->field_0, a0->field_1, a0->field_4, a0->field_8, a0->field_10);
}

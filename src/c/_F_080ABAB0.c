#include "global.h"
#include "structs/CardListData.h"
struct CardListDataOverlay
{
    u8 pad[0xE189];
    u8 byte_E189;
};
struct WordOverlay
{
    u8 pad[0x70C4];
    u32 word_70C4;
};
s32 F_080ABAB0(void) {
    struct CardListDataOverlay *overlay = (struct CardListDataOverlay *)&CardListData;
    if ((overlay->byte_E189 & 0x78) == 0x20)
        return (((struct WordOverlay *)&CardListData)->word_70C4 << 21) >> 21;
    return 0;
}

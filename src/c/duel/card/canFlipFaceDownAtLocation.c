#include "global.h"
#include "game/card.h"
#include "structs/Duelist.h"

s32 CanFlipFaceDownAtLocation(s32 location) {
    return (u16)CanFlipFaceDown(Duelist[(location & 0x80) >> 7].cards[location & 0x7F].card);
}

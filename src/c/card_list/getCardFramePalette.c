#include "global.h"
#include "game/card_frame.h"

#define FRAME_PALETTE(name, scene) card_frame_palettes_##name

DEFINE_GET_FOR_CARD_FRAME(u16, GetCardFramePalette, FRAME_PALETTE)

#include "global.h"
#include "game/field_stamp.h"

/* the marks of closed zones (stamps 50-54) keep palette 0 */
DEFINE_DRAW_STAMP(DrawStampC, c, 12, 16, if (stamp > 49) palette = 0)

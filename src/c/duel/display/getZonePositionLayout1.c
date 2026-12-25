#include "global.h"
#include "game/duel.h"
#include "structs/FieldPosition.h"

u32 GetHandPositionLayout1(u32 player, u32 index);

DEFINE_ZONE_POSITION(GetZonePositionLayout1, field_positions_1, GetHandPositionLayout1)

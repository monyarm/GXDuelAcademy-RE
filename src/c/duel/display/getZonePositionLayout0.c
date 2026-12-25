#include "global.h"
#include "game/duel.h"
#include "structs/FieldPosition.h"

u32 GetHandPositionLayout0(u32 player, u32 index);

DEFINE_ZONE_POSITION(GetZonePositionLayout0, field_positions_4, GetHandPositionLayout0)

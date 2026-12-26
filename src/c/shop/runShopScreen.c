#include "global.h"
#include "game/steps.h"
#include "structs/SysState.h"

s32 StartShop(void);

DEFINE_OPEN_AND_RUN(RunShopScreen, StartShop(), RunShop)

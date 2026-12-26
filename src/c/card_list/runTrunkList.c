#include "global.h"
#include "game/steps.h"
#include "structs/SysState.h"

s32 OpenUnusedTrunkList(s32 a);

DEFINE_OPEN_AND_RUN(RunTrunkList, OpenUnusedTrunkList(0), RunTrunkListSteps)

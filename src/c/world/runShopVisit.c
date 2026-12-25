#include "global.h"
#include "structs/EndingScreen.h"
#include "structs/SysState.h"
#include "game/steps.h"
#include "structs/RoomState.h"

DEFINE_RUN_STEPS(RunShopVisit, shop_visit_steps, SysState.step_1, RESET_STEPS_FROM_2();
                 RoomState.step_started = 0)

#include "global.h"
#include "structs/EndingScreen.h"
#include "game/steps.h"
#include "structs/ShopState.h"

DEFINE_RUN_STEPS(RunShop, shop_steps, ShopState.step, ShopState.substep = 0; ShopState.unk_E0 = 0)

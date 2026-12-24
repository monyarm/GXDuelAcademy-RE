#include "global.h"
#include "structs/EndingScreen.h"
#include "game/steps.h"
#include "structs/ShopState.h"

DEFINE_RUN_STEPS(RunShop, shop_steps, ShopState.step, ShopState.substep = 0; ShopState.text_box_step = 0)

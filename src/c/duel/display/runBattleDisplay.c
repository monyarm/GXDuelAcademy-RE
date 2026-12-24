#include "global.h"
#include "structs/SaveData.h"

u16 RunBattlePicture(u16 value, u16 value2, u16 shown);
u16 RunSimpleBattle(u16 value, u16 value2, u16 shown);

u16 RunBattleDisplay(u16 value, u16 value2, u16 shown) {
    return !SAVE_SIMPLE_BATTLE ? RunBattlePicture(value, value2, shown)
                               : RunSimpleBattle(value, value2, shown);
}

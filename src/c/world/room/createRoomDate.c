#include "global.h"
#include "structs/RoomState.h"
#include "structs/SaveData.h"
#include "structs/Sprite.h"

u32 CreateDateSprites(u32 day, u32 tile, u32 palette, struct Sprite **sprites);

void CreateRoomDate(void) {
    RoomState.counters[0] = CreateDateSprites(SaveData.today, 960, 15, RoomState.sprites);
}

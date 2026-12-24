#include "global.h"
#include "structs/RoomState.h"
#include "structs/SaveData.h"
#include "structs/Sprite.h"

u32 CreateDateSprites(u32 day, u32 tile, u32 palette, struct Sprite **sprites);

void CreateRoomDate(void) {
    RoomState.counters[0] =
        CreateDateSprites(SaveData.today, 240 << 2, 15, (struct Sprite **)&RoomState.unk_24);
}

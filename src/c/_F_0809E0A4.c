#include "global.h"
#include "structs/Sprite.h"
#include "structs/RoomState.h"

void F_0809C8F8(void);
void AnimateRoomCorner(void);
void F_080A17E4(void);
void UpdateRoomNpcs(void);

void F_0809E0A4(void) {
    if (!RoomState.background_off) {
        F_0809C8F8();
        AnimateRoomCorner();
    }
    F_080A17E4();
    UpdateRoomNpcs();
    DrawSprites();
}

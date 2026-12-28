#include "global.h"
#include "structs/Sprite.h"
#include "structs/RoomState.h"

void F_0809C8F8(void);
void AnimateRoomCorner(void);
void RunRoomDialogue(void);
void UpdateRoomNpcs(void);

void UpdateRoomFrame(void) {
    if (!RoomState.background_off) {
        F_0809C8F8();
        AnimateRoomCorner();
    }
    RunRoomDialogue();
    UpdateRoomNpcs();
    DrawSprites();
}

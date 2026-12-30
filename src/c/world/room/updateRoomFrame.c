#include "global.h"
#include "structs/Sprite.h"
#include "structs/RoomState.h"

void RoomBackgroundStub(void);
void AnimateRoomCorner(void);
void RunRoomDialogue(void);
void UpdateRoomNpcs(void);

void UpdateRoomFrame(void) {
    if (!RoomState.background_off) {
        RoomBackgroundStub();
        AnimateRoomCorner();
    }
    RunRoomDialogue();
    UpdateRoomNpcs();
    DrawSprites();
}

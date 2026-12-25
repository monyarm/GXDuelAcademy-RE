#include "global.h"
#include "structs/LayerManager.h"
#include "structs/RoomDialog.h"
#include "structs/RoomState.h"

u16 IsLayerVisible(u16 layer);
void HideLayer(u16 layer);
void BgResetOffsets(void);
u16 GetPlayingSong(void);
void FadeOutMusic(void);

/* puts the room away for another screen; music: its song too */
void LeaveRoomForScreen(u16 music) {
    u32 i;

    for (i = 0; i < 2; i++) {
        if (IsLayerVisible(i) == 1) {
            RoomNpcs.slides[i].was_visible = 1;
            HideLayer(i);
        } else {
            RoomNpcs.slides[i].was_visible = 0;
        }
    }
    RoomState.background_off = 1;
    RoomState.npcs_off = 1;
    BgResetOffsets();
    RoomDialog.open = 0;
    RoomState.return_step = 0;
    RoomState.return_layer = 0;
    if (music == 1) {
        RoomState.previous_song = GetPlayingSong();
        FadeOutMusic();
    }
}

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
void RoomCleanupForMenu(u16 music) {
    u32 i;

    for (i = 0; i < 2; i++) {
        if (IsLayerVisible(i) == 1) {
            RoomNpcs.slides[i].unk_10_2 = 1;
            HideLayer(i);
        } else {
            RoomNpcs.slides[i].unk_10_2 = 0;
        }
    }
    RoomState.unk_154_4 = 1;
    RoomState.unk_154_5 = 1;
    BgResetOffsets();
    RoomDialog.open = 0;
    RoomState.unk_155_0 = 0;
    RoomState.unk_155_3 = 0;
    if (music == 1) {
        RoomState.previous_song = GetPlayingSong();
        FadeOutMusic();
    }
}

#include "global.h"
#include "audio_ids.h"
#include "game/room.h"
#include "structs/LayerManager.h"
#include "structs/RoomState.h"

void SetUpRoomBackgrounds(void);
void InitRoomLayers(void);
const u16 *GetEventScript(u32 script);
u16 RoomScriptExecutor(void);
u16 RoomUiUpdate(void);
void ReloadRoomBackground(void);
u16 ReloadLayer(u16 layer, void *work);
void ShowLayer(u16 layer);
void PlayMusic(enum Music song);
extern u8 MessageText[];

u32 ReturnToRoom(u32 event, u16 music) {
    u32 done = 0;
    u32 layer;

    switch (RoomState.return_step) {
        case 0:
            SetUpRoomBackgrounds();
            RoomState.background_off = 0;
            RoomState.npcs_off = 0;
            InitRoomLayers();
            RoomState.return_layer = 0;
            RoomState.return_step++;
            break;
        case 1: {
            const u16 *script = RoomState.script;

            if (event != 0) RoomState.script = GetEventScript(event);
            else RoomState.script = script + ((struct EventCommand *)script)->halfwords;
            while (RoomScriptExecutor() != 1);
            RoomState.script = script;
            ReloadRoomBackground();
            RoomUiUpdate();
            RoomState.return_step++;
            break;
        }
        case 2:
            layer = RoomState.return_layer;
            if (RoomNpcs.slides[layer].was_visible) {
                if (ReloadLayer(layer, MessageText) == 1) {
                    ShowLayer(layer);
                    RoomState.return_layer++;
                }
            } else {
                RoomState.return_layer++;
            }
            if (RoomState.return_layer == 2) {
                RoomState.return_layer = 0;
                RoomState.return_step++;
            }
            break;
        case 3:
            REG_DISPCNT = DISPCNT_BG0 | DISPCNT_BG2 | DISPCNT_BG3 | DISPCNT_OBJ;
            RoomState.return_step++;
            break;
        default:
            if (music == 1) PlayMusic(RoomState.previous_song);
            RoomState.return_step = 0;
            done = 1;
            break;
    }
    return done;
}

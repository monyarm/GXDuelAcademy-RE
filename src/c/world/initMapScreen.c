#include "global.h"
#include "structs/IslandArea.h"
#include "structs/MapScreen.h"
#include "structs/PdaMail.h"
#include "structs/SaveData.h"
#include "structs/ScreenWork.h"
#include "structs/SysState.h"

void ResetBgAffine(void);
void BgResetOffsets(void);
void FadeScreenToBlack(void);
void SetTextCanvas(void *canvas);
void ScrollMapBg(void);
u16 ChooseMail(struct NewMail *out);

s32 InitMapScreen(void) {
    u32 i, j;

    SysState.gfx_flags = GFX_SPRITES;
    REG_DISPCNT = 0;
    ResetBgAffine();
    BgResetOffsets();
    FadeScreenToBlack();
    REG_BG0CNT = BGCNT_PRIO(1) | BGCNT_CHARBASE(0) | BGCNT_SCREENBASE(31);
    for (i = 0; i < 8; i++) {
        const u16 *room = island_areas[i].menu;

        MapScreen.pins[i] = 0;
        for (j = 0; j < island_areas[i].menu_count; j++) {
            if (SaveData.rooms[*room].open && !SaveData.rooms[*room].closed) {
                MapScreen.pins[i] |= 1;
                break;
            }
            room++;
        }
    }
    SetTextCanvas(&ScreenWork);
    InitSprites(&MapScreen.sprites);
    MapScreen.next_screen = NULL;
    MapScreen.mail_event = ChooseMail(&MapScreen.new_mail);
    SysState.vblank_callback = ScrollMapBg;
    return 1;
}

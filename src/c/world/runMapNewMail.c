#include "global.h"
#include "audio_ids.h"
#include "game/map.h"
#include "structs/MapBand.h"

void PlaySfx(enum Sound sound);
void CreateMapMailSprites(void);
void ShowMapMailIcon(u16 shown);
void StartMapBand(void);
u32 SlideInMapBand(void);
void ShowMapMailText(void);
s32 SlideInMapMailText(void);
void FreeMapMailSprites(void);
u32 CloseMapBand(void);
void ResetMapWindows(void);
void MoveMapCursor(void);
void DrawNewMapColumns(void);
void MoveMapPins(void);
void RunMapAreaName(void);

/* "you have mail" over the map, then the PDA */
s32 RunMapNewMail(void) {
    s32 done = 0;

    switch (SysState.step_2) {
        case 0:
            CreateMapMailSprites();
            MapBand.frames_left = 60;
            PlaySfx(SOUND_DUEL_WIN);
            SysState.step_2++;
            break;
        case 1:
            if (--MapBand.frames_left & 16) ShowMapMailIcon(0);
            else ShowMapMailIcon(1);
            if (MapBand.frames_left <= 0) {
                StartMapBand();
                SysState.step_2++;
            }
            break;
        case 2:
            if (SlideInMapBand() == 1) {
                ShowMapMailText();
                SysState.step_2++;
            }
            break;
        case 3:
            if (SlideInMapMailText() == 1) {
                MapBand.frames_left = 60;
                SysState.step_2++;
            }
            break;
        case 4:
            if (--MapBand.frames_left == 0) {
                FreeMapMailSprites();
                SysState.step_2++;
            }
            break;
        case 5:
            if (CloseMapBand() == 1) SysState.step_2++;
            break;
        case 6:
            ResetMapWindows();
            SysState.step_2++;
            break;
        case 7:
            NEXT_MAP_STEP(MAP_STEP_PDA);
            done = 1;
            break;
    }
    MoveMapCursor();
    DrawNewMapColumns();
    MoveMapPins();
    RunMapAreaName();
    return done;
}

#include "global.h"
#include "audio_ids.h"
#include "game/room.h"
#include "game/save.h"
#include "structs/RoomState.h"
#include "structs/SaveData.h"
#include "structs/Sprite.h"
#include "structs/SysState.h"

void LoadMailIcon(u32 tile, u32 palette);
void DrawYouHaveMail(u32 tile, u32 palette);
void PlaySfx(enum Sound sound);

#define MAIL_ICON       RoomState.sprites[0]
#define MAIL_TEXT       (&RoomState.sprites[1])
#define MAIL_TEXT_COUNT RoomState.counters[0]

s32 ShowYouHaveMail(void) {
    s32 done = 0;
    u32 i;

    switch (SysState.step_2) {
        case 0:
            LoadMailIcon(0x1C0, 14);
            MAIL_ICON = AllocateSprite(4, 28, 0x1C0);
            MAIL_ICON->shape = SPRITE_SHAPE(32, 16);
            MAIL_ICON->palette = 14;
            MAIL_ICON->flags |= SPRITE_HIDDEN | SPRITE_BLEND;
            SET_SPRITE_PRIORITY(MAIL_ICON, 0);
            SET_SPRITE_ORDER(MAIL_ICON, 0);
            REG_BLDALPHA = 16;
            RoomState.wait_frames = 60;
            SysState.step_2++;
            PlaySfx(SOUND_DUEL_WIN);
            break;
        case 1:
            RoomState.wait_frames--;
            if (RoomState.wait_frames & 16) HIDE_SPRITE(MAIL_ICON);
            else SHOW_SPRITE(MAIL_ICON);
            if (RoomState.wait_frames <= 0) {
                REG_WININ = WINCNT_BUILD(WINCNT_ALL | WINCNT_BLD, WINCNT_ALL | WINCNT_BLD);
                REG_WINOUT = WINCNT_BUILD(WINCNT_ALL & ~WINCNT_BG2, WINCNT_ALL | WINCNT_BLD);
                REG_WIN0H = WINDOW_RANGE(0, 240);
                REG_WIN0V = WINDOW_RANGE(24, 24);
                REG_DISPCNT |= DISPCNT_WIN0;
                REG_BLDCNT = BLDCNT_BLACK | BLDCNT_TOP(BLDCNT_BG3 | BLDCNT_OBJ) |
                             BLDCNT_BOT(BLDCNT_ALL | BLDCNT_BACKDROP);
                REG_BLDY = 0;
                RoomState.wait_frames = 30;
                DrawYouHaveMail(0x1C4, 15);
                MAIL_TEXT_COUNT = CreateSprites(MAIL_TEXT, 0x1C00F0, 0x2001C, 0xF01C4, SPRITE_BLEND);
                SysState.step_2++;
            }
            break;
        case 2: {
            s32 width, darkness;

            RoomState.wait_frames -= SAVE_ANIMATION_SPEED + 1;
            RoomState.wait_frames = RoomState.wait_frames < 0 ? 0 : RoomState.wait_frames;
            REG_DISPCNT |= DISPCNT_BG2;
            width = 240 - Div(RoomState.wait_frames * 240, 30);
            darkness = 8 - Div(RoomState.wait_frames * 8, 30);
            REG_WIN0H = WINDOW_RANGE_BYTES(0, width);
            REG_WIN0V = WINDOW_RANGE(24, 48);
            REG_BLDY = darkness;
            if (RoomState.wait_frames == 0) {
                RoomState.wait_frames = 30;
                SysState.step_2++;
            }
            break;
        }
        case 3: {
            s32 distance, x;

            RoomState.wait_frames--;
            distance = 240 - 32;
            x = Div(RoomState.wait_frames * distance, 30) + 32;
            MoveSprites(MAIL_TEXT, MAIL_TEXT_COUNT, POSITION((u16)x, 28));
            if (RoomState.wait_frames == 0) {
                RoomState.wait_frames = 60;
                SysState.step_2++;
            }
            break;
        }
        case 4:
            RoomState.wait_frames--;
            if (RoomState.wait_frames == 0) {
                FreeSprite(MAIL_ICON);
                for (i = 1; i <= MAIL_TEXT_COUNT; i++) FreeSprite(RoomState.sprites[i]);
                REG_WININ = WINCNT_BUILD(WINCNT_ALL | WINCNT_BLD, WINCNT_ALL | WINCNT_BLD);
                REG_WINOUT = WINCNT_BUILD(WINCNT_ALL, WINCNT_ALL | WINCNT_BLD);
                RoomState.wait_frames = 30;
                SysState.step_2++;
            }
            break;
        case 5: {
            s32 height, darkness;

            RoomState.wait_frames -= SAVE_ANIMATION_SPEED + 1;
            RoomState.wait_frames = RoomState.wait_frames < 0 ? 0 : RoomState.wait_frames;
            REG_DISPCNT |= DISPCNT_BG2;
            height = Div(RoomState.wait_frames * 12, 30);
            darkness = 8;
            REG_WIN0H = WINDOW_RANGE(0, 240);
            REG_WIN0V = WINDOW_RANGE_BYTES(36 - height, height + 36);
            REG_BLDY = darkness;
            if (RoomState.wait_frames == 0) SysState.step_2++;
            break;
        }
        case 6:
            REG_WININ = WINCNT_BUILD(WINCNT_ALL | WINCNT_BLD, WINCNT_ALL | WINCNT_BLD);
            REG_WINOUT = WINCNT_BUILD(WINCNT_ALL | WINCNT_BLD, WINCNT_ALL | WINCNT_BLD);
            REG_WIN0H = WINDOW_RANGE(0, 240);
            REG_WIN0V = WINDOW_RANGE(0, 160);
            REG_DISPCNT &= ~DISPCNT_WIN0;
            REG_BLDCNT = BLDCNT_TOP(BLDCNT_ALL | BLDCNT_BACKDROP) | BLDCNT_BOT(BLDCNT_ALL | BLDCNT_BACKDROP);
            REG_BLDY = 0;
            SysState.step_2++;
            break;
        default:
            NEXT_NIGHT_ROOM_STEP(NIGHT_ROOM_PDA);
            done = 1;
            break;
    }
    return done;
}

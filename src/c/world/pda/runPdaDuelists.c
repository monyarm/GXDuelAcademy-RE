#include "global.h"
#include "audio_ids.h"
#include "characters.h"
#include "game/gfx.h"
#include "game/mail.h"
#include "rooms.h"
#include "structs/PdaDuelistsScreen.h"
#include "structs/PdaScreen.h"
#include "structs/SysState.h"

void PulsePdaCursor(void);
u32 DrawPdaDuelists(void);
void DrawDuelistBio(u16 duelist);
void DrawDuelAppointment(u16 days, u16 period);
void SetDuelAppointmentHighlight(u16 row);
void DrawPdaSchedulePanels(void);
u32 RefusesAppointment(s32 day, u32 period, s32 character);
u32 ChooseAppointmentRoom(u32 days, u32 period, u32 character);
u16 PlanAppointment(u32 day, u32 period, u32 character, u32 room);

/* places in the 3x3 grid of duelists */
enum
{
    FIRST,
    MIDDLE,
    LAST,
};

#define PERIODS          3
#define LAST_APPOINTMENT (7 * PERIODS - 1) /* a week ahead */

#define CHOOSE_DUELIST(row, column) PdaDuelistsScreen.duelist = pda_duelist_cells[row][column]

/* the cursor came into this column: it keeps its row where the column has a duelist there */
#define ENTER_COLUMN()                                                        \
    if (PdaDuelistsScreen.column == MIDDLE) {                                 \
        if (PdaDuelistsScreen.center_row != MIDDLE &&                         \
            PdaDuelistsScreen.center_row != PdaDuelistsScreen.side_row)       \
            PdaDuelistsScreen.center_row = MIDDLE;                            \
        CHOOSE_DUELIST(PdaDuelistsScreen.center_row, MIDDLE);                 \
    } else {                                                                  \
        if (PdaDuelistsScreen.center_row != MIDDLE)                           \
            PdaDuelistsScreen.side_row = PdaDuelistsScreen.center_row;        \
        CHOOSE_DUELIST(PdaDuelistsScreen.side_row, PdaDuelistsScreen.column); \
    }

/* the highlighted arrow is the one at which the list ends */
#define SHOW_APPOINTMENT(end, arrow)                                                         \
    if (PdaDuelistsScreen.cell == (end)) SetDuelAppointmentHighlight(arrow);                 \
    else REG_DISPCNT &= ~DISPCNT_WIN0;                                                       \
    DrawDuelAppointment(PdaDuelistsScreen.cell / PERIODS, PdaDuelistsScreen.cell % PERIODS); \
    PlaySfx(SOUND_CURSOR)

/* the duelists' bios; the player can ask one whose records are open for a duel in the next seven days. 1 when a mail
   is on its way or B was pressed */
s32 RunPdaDuelists(void) {
    s32 done = 0;
    u32 duelist = PdaDuelistsScreen.duelist;

    PulsePdaCursor();
    DrawPdaDuelists();
    switch (PdaScreen.substep) {
        case 0:
            if (SysState.keys_pressed & KEY_UP) {
                if (PdaDuelistsScreen.column == MIDDLE) {
                    if (PdaDuelistsScreen.center_row != FIRST) {
                        PdaDuelistsScreen.center_row--;
                        CHOOSE_DUELIST(PdaDuelistsScreen.center_row, MIDDLE);
                    }
                } else if (PdaDuelistsScreen.side_row == LAST) {
                    PdaDuelistsScreen.side_row = FIRST;
                    CHOOSE_DUELIST(FIRST, PdaDuelistsScreen.column);
                }
            }
            if (SysState.keys_pressed & KEY_DOWN) {
                if (PdaDuelistsScreen.column == MIDDLE) {
                    if (PdaDuelistsScreen.center_row < LAST) {
                        PdaDuelistsScreen.center_row++;
                        CHOOSE_DUELIST(PdaDuelistsScreen.center_row, MIDDLE);
                    }
                } else if (PdaDuelistsScreen.side_row == FIRST) {
                    PdaDuelistsScreen.side_row = LAST;
                    CHOOSE_DUELIST(LAST, PdaDuelistsScreen.column);
                }
            }
            if (SysState.keys_pressed & KEY_LEFT) {
                if (PdaDuelistsScreen.column != FIRST) {
                    PdaDuelistsScreen.column--;
                    ENTER_COLUMN()
                }
            }
            if (SysState.keys_pressed & KEY_RIGHT) {
                if (PdaDuelistsScreen.column < LAST) {
                    PdaDuelistsScreen.column++;
                    ENTER_COLUMN()
                }
            }
            if (PdaDuelistsScreen.duelist != duelist) {
                DrawDuelistBio(PdaDuelistsScreen.duelist);
                PlaySfx(SOUND_CURSOR);
            }
            if (SysState.keys_pressed & KEY_A) {
                if (HAS_BIT(PdaDuelistsScreen.open_records, PdaDuelistsScreen.duelist)) {
                    DrawDuelAppointment(0, 0);
                    SetDuelAppointmentHighlight(0);
                    PdaDuelistsScreen.cell = 0;
                    PdaScreen.substep++;
                    PlaySfx(SOUND_CONFIRM);
                } else {
                    PlaySfx(SOUND_ERROR);
                }
            } else if (SysState.keys_pressed & KEY_B) {
                PlaySfx(SOUND_CANCEL);
                done = 1;
            }
            break;
        case 1:
            if (SysState.keys_pressed & KEY_UP) {
                if (PdaDuelistsScreen.cell != 0) {
                    PdaDuelistsScreen.cell--;
                    SHOW_APPOINTMENT(0, 0);
                }
            }
            if (SysState.keys_pressed & KEY_DOWN) {
                if (PdaDuelistsScreen.cell < LAST_APPOINTMENT) {
                    PdaDuelistsScreen.cell++;
                    SHOW_APPOINTMENT(LAST_APPOINTMENT, 1);
                }
            }
            if (SysState.keys_pressed & KEY_A) {
                REG_DISPCNT &= ~DISPCNT_WIN0;
                PlaySfx(SOUND_CONFIRM);
                PdaScreen.substep++;
                REG_DISPCNT &= ~DISPCNT_BG1;
            } else if (SysState.keys_pressed & KEY_B) {
                REG_DISPCNT &= ~DISPCNT_WIN0;
                DrawDuelistBio(PdaDuelistsScreen.duelist);
                PdaScreen.substep--;
                PlaySfx(SOUND_CANCEL);
            }
            DrawPdaSchedulePanels();
            break;
        case 2: {
            u16 days = PdaDuelistsScreen.cell / PERIODS;
            s32 day = days + 1;
            u16 period = PdaDuelistsScreen.cell % PERIODS;
            Character32 character = pda_duelist_characters[PdaDuelistsScreen.duelist];
            s32 accepted = 0;
            Room32 room; /* not set if the duelist refuses at once */

            if (!RefusesAppointment(day, period, character)) {
                room = ChooseAppointmentRoom(day, period, character);
                accepted = PlanAppointment(day, period, character, room) != 0;
            }
            SysState.mail_duel_room = room;
            switch (character) { /* where the answer comes from */
                case CHARACTER_JADEN:
                case CHARACTER_SYRUS:
                case CHARACTER_CHUMLEY:
                    room = ROOM_SLIFER_RED_DORM_JADENS_ROOM;
                    break;
                case CHARACTER_BASTION:
                    room = ROOM_RA_YELLOW_DORM_YOUR_ROOM;
                    break;
                case CHARACTER_ALEXIS:
                    room = ROOM_OBELISK_BLUE_GIRLS_DORM_YOUR_ROOM;
                    break;
                case CHARACTER_CHAZZ:
                case CHARACTER_ZANE:
                    room = ROOM_OBELISK_BLUE_BOYS_DORM_YOUR_ROOM;
                    break;
                default:
                    room = ROOM_DUEL_ACADEMY_FRONT_OF_SCHOOL;
                    break;
            }
            if (accepted) SEND_MAIL(MAIL_ACCEPTS_DUEL, character, room)
            else SEND_MAIL(MAIL_DECLINES_DUEL, character, room)
            done = 1;
            break;
        }
    }
    return done;
}

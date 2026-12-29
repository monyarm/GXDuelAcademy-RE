#include "global.h"
#include "characters.h"
#include "game/random.h"
#include "rooms.h"
#include "structs/SaveData.h"

#define ALL_ROOMS    (MASK_BIT(ROOM_COUNT) - 2) /* 1 to 25 */
#define NOT_IN(room) rooms &= ~MASK_BIT(room)

/* a room at random where a character can meet the player in days days, or 0 if none is open */
u32 ChooseAppointmentRoom(u32 days, u32 period, u32 character) {
    u32 list[ROOM_COUNT];
    u32 open = 0;
    u32 weekday = (SaveData.today + days) % 7;
    enum Dorm dorm = SaveData.player.dorm;
    u32 rooms = ALL_ROOMS;
    u32 i;

    /* never there, though the lists below name some of them again */
    NOT_IN(ROOM_DUEL_ACADEMY_SHOP);
    NOT_IN(ROOM_DUEL_ACADEMY_PRINCIPALS_OFFICE);
    NOT_IN(ROOM_DUEL_ACADEMY_DR_CROWLERS_ROOM);
    NOT_IN(ROOM_OBELISK_BLUE_GIRLS_DORM_LOBBY);
    NOT_IN(ROOM_OBELISK_BLUE_GIRLS_DORM_YOUR_ROOM);
    NOT_IN(ROOM_OBELISK_BLUE_BOYS_DORM_YOUR_ROOM);
    NOT_IN(ROOM_RA_YELLOW_DORM_YOUR_ROOM);
    NOT_IN(ROOM_SLIFER_RED_DORM_YOUR_ROOM);
    NOT_IN(ROOM_OBELISK_BLUE_BOYS_DORM_FRONT_OF_DORM);
    NOT_IN(ROOM_OBELISK_BLUE_BOYS_DORM_LOBBY);
    NOT_IN(ROOM_OBELISK_BLUE_GIRLS_DORM_FRONT_OF_DORM);
    NOT_IN(ROOM_RA_YELLOW_DORM_FRONT_OF_DORM);
    NOT_IN(ROOM_RA_YELLOW_DORM_CAFETERIA);
    NOT_IN(ROOM_SLIFER_RED_DORM_FRONT_OF_DORM);
    NOT_IN(ROOM_SLIFER_RED_DORM_CAFETERIA);
    if (character >= CHARACTER_ALEXIS && character <= CHARACTER_ZANE) {
        NOT_IN(ROOM_SLIFER_RED_DORM_HEADMASTERS_ROOM);
        NOT_IN(ROOM_SLIFER_RED_DORM_JADENS_ROOM);
    }
    if (character == CHARACTER_BASTION) {
        NOT_IN(ROOM_SLIFER_RED_DORM_FRONT_OF_DORM);
        NOT_IN(ROOM_SLIFER_RED_DORM_CAFETERIA);
        NOT_IN(ROOM_SLIFER_RED_DORM_YOUR_ROOM);
        NOT_IN(ROOM_SLIFER_RED_DORM_HEADMASTERS_ROOM);
        NOT_IN(ROOM_SLIFER_RED_DORM_JADENS_ROOM);
        NOT_IN(ROOM_OBELISK_BLUE_BOYS_DORM_FRONT_OF_DORM);
        NOT_IN(ROOM_OBELISK_BLUE_BOYS_DORM_LOBBY);
        NOT_IN(ROOM_OBELISK_BLUE_BOYS_DORM_YOUR_ROOM);
        NOT_IN(ROOM_OBELISK_BLUE_GIRLS_DORM_FRONT_OF_DORM);
        NOT_IN(ROOM_OBELISK_BLUE_GIRLS_DORM_LOBBY);
        NOT_IN(ROOM_OBELISK_BLUE_GIRLS_DORM_YOUR_ROOM);
    }
    if (character >= CHARACTER_JADEN && character <= CHARACTER_CHUMLEY) {
        NOT_IN(ROOM_SLIFER_RED_DORM_HEADMASTERS_ROOM);
        NOT_IN(ROOM_SLIFER_RED_DORM_JADENS_ROOM);
        NOT_IN(ROOM_RA_YELLOW_DORM_FRONT_OF_DORM);
        NOT_IN(ROOM_RA_YELLOW_DORM_CAFETERIA);
        NOT_IN(ROOM_RA_YELLOW_DORM_YOUR_ROOM);
        NOT_IN(ROOM_OBELISK_BLUE_BOYS_DORM_FRONT_OF_DORM);
        NOT_IN(ROOM_OBELISK_BLUE_BOYS_DORM_LOBBY);
        NOT_IN(ROOM_OBELISK_BLUE_BOYS_DORM_YOUR_ROOM);
        NOT_IN(ROOM_OBELISK_BLUE_GIRLS_DORM_FRONT_OF_DORM);
        NOT_IN(ROOM_OBELISK_BLUE_GIRLS_DORM_LOBBY);
        NOT_IN(ROOM_OBELISK_BLUE_GIRLS_DORM_YOUR_ROOM);
    }
    if (character >= CHARACTER_CHAZZ && character <= CHARACTER_ZANE) {
        NOT_IN(ROOM_OBELISK_BLUE_BOYS_DORM_FRONT_OF_DORM);
        NOT_IN(ROOM_OBELISK_BLUE_BOYS_DORM_LOBBY);
        NOT_IN(ROOM_OBELISK_BLUE_BOYS_DORM_YOUR_ROOM);
    }
    if (character == CHARACTER_ALEXIS) {
        NOT_IN(ROOM_OBELISK_BLUE_BOYS_DORM_FRONT_OF_DORM);
        NOT_IN(ROOM_OBELISK_BLUE_BOYS_DORM_LOBBY);
        NOT_IN(ROOM_OBELISK_BLUE_BOYS_DORM_YOUR_ROOM);
    }
    if (period == PERIOD_MORNING && (weekday == 6 || weekday == 0)) /* only at school on a weekend morning */
        rooms &= MASK_BIT(ROOM_DUEL_ACADEMY_FRONT_OF_SCHOOL) | MASK_BIT(ROOM_DUEL_ACADEMY_DUEL_ARENA) |
                 MASK_BIT(ROOM_DUEL_ACADEMY_TEST_ROOM) | MASK_BIT(ROOM_DUEL_ACADEMY_CLASSROOM) |
                 MASK_BIT(ROOM_DUEL_ACADEMY_GYM);
    if (dorm <= DORM_RA) {
        NOT_IN(ROOM_OBELISK_BLUE_BOYS_DORM_LOBBY);
        NOT_IN(ROOM_OBELISK_BLUE_BOYS_DORM_YOUR_ROOM);
    }
    for (i = 1; i < ROOM_COUNT; i++)
        if (SaveData.rooms[i].open && !SaveData.rooms[i].closed) open |= MASK_BIT(i);
    open &= rooms;
    if (open == 0) return 0;
    rooms = 0; /* from here on, how many there are */
    for (i = 1; i < ROOM_COUNT; i++)
        if (open & MASK_BIT(i)) list[rooms++] = i;
    return list[Mod(Random(), rooms)];
}

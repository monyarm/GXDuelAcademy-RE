#include "global.h"
#include "game/character_event.h"

/* The event of an appointment with each character (SetRoomAppointmentEvent). */
#define DEFINE_APPOINTMENT(Name, NAME)                                   \
    u32 Get##Name##AppointmentEvent(void) {                              \
        u32 event;                                                       \
                                                                         \
        EVENT_BY_RANK(SaveData.player.rank, EVENT_##NAME##_APPOINTMENT); \
        return event;                                                    \
    }
/* who does not take mail makes none */
#define DEFINE_NO_APPOINTMENT(Name)         \
    u32 Get##Name##AppointmentEvent(void) { \
        return 0;                           \
    }

DEFINE_APPOINTMENT(Jaden, JADEN)
DEFINE_APPOINTMENT(Syrus, SYRUS)
DEFINE_APPOINTMENT(Chumley, CHUMLEY)
DEFINE_APPOINTMENT(Bastion, BASTION)
DEFINE_APPOINTMENT(Alexis, ALEXIS)
DEFINE_APPOINTMENT(Chazz, CHAZZ)
DEFINE_APPOINTMENT(Zane, ZANE)
DEFINE_NO_APPOINTMENT(Crowler)
DEFINE_NO_APPOINTMENT(Banner)
DEFINE_NO_APPOINTMENT(Fontaine)
DEFINE_NO_APPOINTMENT(Sartyr)
DEFINE_NO_APPOINTMENT(Jasmine)
DEFINE_NO_APPOINTMENT(Mindy)
DEFINE_NO_APPOINTMENT(Brier)
DEFINE_NO_APPOINTMENT(Beauregard)
DEFINE_NO_APPOINTMENT(Dimitri)
DEFINE_NO_APPOINTMENT(Damon)
DEFINE_NO_APPOINTMENT(Torrey)
DEFINE_NO_APPOINTMENT(Blair)
DEFINE_NO_APPOINTMENT(Blair1)
DEFINE_NO_APPOINTMENT(Gerard)
DEFINE_NO_APPOINTMENT(CronyA)
DEFINE_NO_APPOINTMENT(CronyB)
DEFINE_NO_APPOINTMENT(ShadowDuelist)
DEFINE_NO_APPOINTMENT(MysteryDuelist)
DEFINE_NO_APPOINTMENT(Character27)
DEFINE_NO_APPOINTMENT(Sheppard)
DEFINE_NO_APPOINTMENT(Dorothy)
DEFINE_NO_APPOINTMENT(Sadie)
DEFINE_NO_APPOINTMENT(Proctor)

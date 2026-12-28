#ifndef DEMO_DUEL_H
#define DEMO_DUEL_H

#include "structs/SaveData.h"

/* the scripted demo duel */
struct DemoDuel
{
    u8 unused_0;
    u8 show_cut_ins:1; /* the option it changes, put back at its end */
    u8 unused_1_1:7;
    u8 unused_2[2];
};
ASSERT_SIZE(DemoDuel, 4);

extern struct DemoDuel DemoDuel;

#endif

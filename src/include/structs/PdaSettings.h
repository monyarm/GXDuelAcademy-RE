#ifndef PDA_SETTINGS_H
#define PDA_SETTINGS_H

#include "structs/ObjAnime.h"

/* the PDA's settings page: the options of the save data while they are being changed */
struct PdaSettings
{
    u8 row:3;
    u8 animation_speed:2;
    u8 confirm_activation:1;
    u8 simple_battle:1;
    u8 show_cut_ins:1;
    u8 japanese_names:1;
    u8 unused_1_1:7;
    u8 unused_2[2];
    struct ObjAnime cursor;
};

extern struct PdaSettings PdaSettings;

#endif

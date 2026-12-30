#ifndef ANNOUNCEMENT_H
#define ANNOUNCEMENT_H

#include "characters.h"

/* a line of a scripted duel */
struct Announcement
{
    Character8 speaker;
    u8 expression;
    const char *text;
    u16 card; /* Konami ids */
    u16 other;
};

extern const struct Announcement demo_power_bond_lines[];
extern const struct Announcement demo_cyber_end_lines[];

void AnnounceMove(const struct Announcement *line);

#endif

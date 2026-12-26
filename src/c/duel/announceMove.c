#include "global.h"

/* a line of a scripted duel */
struct Announcement
{
    u8 player;
    u8 kind;
    const char *text;
    u16 card; /* Konami ids */
    u16 other;
};

void DuelistAnnouncingMove(u16 player, u16 kind, const char *text, u16 card, u16 other);

void AnnounceMove(struct Announcement *line) {
    DuelistAnnouncingMove(line->player, line->kind, line->text, line->card, line->other);
}

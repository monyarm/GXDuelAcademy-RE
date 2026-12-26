#ifndef GAME_MESSAGE_H
#define GAME_MESSAGE_H

/* an event's message in the text box: StartMessage, then RunMessage every frame until MESSAGE_CLOSED */
enum MessageStep
{
    MESSAGE_START,
    MESSAGE_OPENING,
    MESSAGE_SHOWN,
    MESSAGE_CLOSING,
    MESSAGE_CLOSED_NEXT,
    MESSAGE_CLOSED,
    MESSAGE_TWO_BYTES = 0xFFF, /* no value: gives the packed enum its size */
} __attribute__((packed));

void StartMessage(const char *text, u32 size);
u32 RunMessage(void);

#endif

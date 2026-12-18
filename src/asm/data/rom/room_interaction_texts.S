.thumb
    .balign 4
room_interaction_texts:   @ 12 text pool strings (no direct literal reference)
    .word text_101, text_102, text_103, text_104, text_105, text_106
    .word text_107, text_108, text_109, text_110, text_111, text_112
D_097EDA38:
    .word RoomUiInit+1, RoomScriptExecutor+1, RoomUiUpdate+1, F_0809E598+1
    .word F_0809E5E8+1, F_0809E6B4+1, F_0809E6F4+1, 0x00000000
D_097EDA58:
    .word RoomUiInit+1, F_0809E780+1, F_0809E598+1, ShowBedtimeThought+1
    .word F_0809E95C+1, F_0809EA88+1, RenderRoomMenu+1, F_0809F0F4+1
    .word F_0809F118+1, RoomMenuInputHandler+1, F_0809F3DC+1, F_0809F48C+1
    .word F_0809F594+1, F_0809F68C+1, F_0809F960+1, F_0809FA8C+1
    .word ShowBedtimeThought+1, F_0809E468+1, F_0809E4A0+1, F_0809E780+1
    .word F_0809E598+1, ShowBedtimeThought+1, ShowMorningThought+1
    .word F_0809FB74+1, 0x00000000   @ (a Thumb entry inside a function file), end of table
D_097EDABC:
    .word F_0809FC40+1, F_0809FC50+1, F_0809FC60+1, 0x00000000
D_097EDACC:
    .word text_57, text_56, 0x00000000, 0x00000000
    .word text_55, text_57, text_56, 0x00000000
    .word text_55, text_57, text_56, text_61
D_097EDAFC:
    .word RoomHandlerSlot0+1, RoomHandlerSlot1+1, RoomHandlerSlot2+1, RoomHandlerSlot3+1
    .word RoomHandlerSlot4+1, RoomHandlerSlot5+1, F_080A71EC+1, F_080A72CC+1
    .word RoomHandlerSlot8+1, F_080A7558+1, F_080A7588+1, F_080A760C+1
    .word F_080A7828+1, F_080A7A0C+1, F_080A7AE8+1, F_080A7B28+1
    .word F_080A7B5C+1, 0x00000000
D_097EDB44:
    .word 0x00000000, 0x003768B0
D_097EDB4C:
    .word F_080A88AC+1, F_080A88FC+1, F_080A9458+1, F_080A947C+1
    .word F_080A94DC+1
    .word 0   @ end of table

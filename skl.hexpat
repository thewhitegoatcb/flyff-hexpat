#pragma author WhiteGoat
#pragma description Flyff SKL File Format
#pragma MIME model/skl

import std.io;

struct Vec4 {
    float x, y, z, w;
} [[format("vec4_formatter")]];

fn vec4_formatter(Vec4 v) {
    return std::format("{}, {}, {}, {}", v.x, v.y, v.z, v.w);
};

struct Matrix {
    Vec4 m[4];
};

struct Bone {
    u32 name_len;
    char name[name_len];
    Matrix TM;
    Matrix inverse_TM;
    Matrix local_TM;
    s32 parent_id;
};

struct Skeleton {
    u32 version;
    u32 bone_id;
    u32 bone_count;
    Bone bone[bone_count];
    
    u32 send_vs;
    float local_RH[16];
    float local_shield[16];
    float local_knuckle[16];
    
    if(version == 5){
        float events[12];
        u32 event_parents_ids[4];
    } else if(version >= 6){
        float events[24];
        u32 event_parents_ids[8];
    }
    if(version == 7)
        float local_LH[16];
};

Skeleton skel @ 0x0;

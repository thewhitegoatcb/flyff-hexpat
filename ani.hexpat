#pragma author WhiteGoat
#pragma description Flyff ANI File Format
#pragma MIME model/ani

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

struct TMAnimation
{
    Vec4 rot;
    float pos[3];
};

struct Frames
{
    u32 frame;
    
    if(frame == 1){
        TMAnimation tm_ani[parent.frame_count];
    } else {
        Matrix TM;
    }
};

struct Bone {
    u32 name_len;
    char name[name_len];
    Matrix inverse_TM;
    Matrix local_TM;
    s32 parent_id;
};

struct MotionAttribute
{
    u32 type;
    s32 sound_id;
    float frame;
};

struct Animation {
    u32 version;
    u32 id;
    float per_slerp;
    u8 unused[32];
    u32 bone_count;
    u32 frame_count;
    u32 paths;
    
    if(paths){
        float vec[3*frame_count];
    }
    
    Bone bones[bone_count];
    
    u32 ani_count;

    Frames frames[bone_count];
    MotionAttribute attribues[frame_count];
    
    u32 event_count;

};

Animation ani @ 0x0;

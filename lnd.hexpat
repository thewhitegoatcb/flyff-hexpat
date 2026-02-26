#pragma author WhiteGoat
#pragma description Flyff LND File Format
#pragma MIME model/lnd

import std.io;

const u32 MAP_SIZE = 128;
const u32 NUM_PATCHES_PER_SIDE = 16;
const u32 NUM_PATCHES = NUM_PATCHES_PER_SIDE * NUM_PATCHES_PER_SIDE;

struct Vec3 {
    float x, y, z;
} [[format("vec3_formatter")]];

fn vec3_formatter(Vec3 v) {
    return std::format("{}, {}, {}", v.x, v.y, v.z);
};

struct WaterHeight {
    u8 height;
    u8 texture;
};

struct Layer {
    u16 texture_id;
    u32 patch_enable[NUM_PATCHES];
    u32 light_map[MAP_SIZE * MAP_SIZE];
};

enum ObjectType: u16 {
    OBJ = 0,    
    ANI,
    CTRL,
    SFX,
    ITEM,
    MOVER,
    REGION,
    SHIP,
};

enum ObjectAttribute: u16 {
    None = 0,
    Invisible_Collision,
    Invisible,
};

struct Object {    
    ObjectType type;
    padding[2];
    float rot_y;
    float rot_x;
    padding[4];
    float rot_z;
    Vec3 pos; //x,z multipled by MPU(4) ?
    Vec3 scale;
    ObjectType type_2;
    ObjectAttribute obj_attribute;
    
    u32 model_id;
    s32 motion;
    u32 ai_interface;
    u32 ai_state;
};

struct Landscape {
    u32 version;
    if(version >= 1) {
        u32 x;
        u32 y;
    }

    float height_map[(MAP_SIZE + 1) * (MAP_SIZE + 1)];
    WaterHeight water_height[NUM_PATCHES];

    if(version >= 2) {
        u8 land_attributes[NUM_PATCHES];
    }
    
    u8 layer_count;
    Layer layers[layer_count];
    
    u32 object_count;
    Object objects[object_count];
    
    u32 sfx_count;
    Object sfx[sfx_count];
};

Landscape landscape @ 0x0;

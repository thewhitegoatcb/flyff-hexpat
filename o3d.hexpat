#pragma author "Frostiae"
#pragma description "Flyff O3D File Format"

import std.io;
import std.string;
import std.core;

struct Vec4 {
    float x, y, z, w;
} [[format("vec4_formatter")]];

struct Vec3 {
    float x, y, z;
} [[format("vec3_formatter")]];

struct Vec2 {
    float x, y;
} [[format("vec2_formatter")]];

fn vec4_formatter(Vec4 v) {
    return std::format("{}, {}, {}, {}", v.x, v.y, v.z, v.w);
};

fn vec3_formatter(Vec3 v) {
    return std::format("{}, {}, {}", v.x, v.y, v.z);
};

fn vec2_formatter(Vec2 v) {
    return std::format("{}, {}", v.x, v.y);
};

struct Transform {
    float v[16];
};

struct Bone {
    s32 name_len;
    char name[name_len];
    Transform inverse_transform;
    Transform local_transform;
    s32 parent_id;
};

struct TMAnimation {
    Bone ani_bones[parent.bone_count];
    s32 ani_count;
};

struct SkinVertex {
    Vec3 position;
    float weight1;
    float weight2;
    u16 index1;
    u16 index2;
    Vec3 normal;
    Vec2 uv;
};

struct NormalVertex {
    Vec3 position;
    Vec3 normal;
    Vec2 uv;
};

enum GMType : s32 {
    Error = -1,
    Normal = 0,
    Skin = 1,
    Bone = 2
};

struct Material {
    Vec4 diffuse;
    Vec4 ambient;
    Vec4 specular;
    Vec4 emissive;
    float power;
    s32 texture_name_length;
    char texture_name[texture_name_length];
};

struct MaterialBlock {
    s32 start_vertex;
    s32 primitive_count;
    s32 material_id;
    u32 effect;
    s32 amount;
    s32 used_bone_count;
    s32 used_bones[28];
};

struct Geometry<auto gm_type> {
    Vec3 bbmin;
    Vec3 bbmax;
    s32 opacity;
    s32 bump;
    s32 rigid;
    u8 unused[28];
    s32 vertex_list_count;
    s32 vertex_count;
    s32 face_list_count;
    s32 index_count;
    Vec3 vertex_list[vertex_list_count];
    
    if (gm_type == GMType::Normal) {
        NormalVertex vertices[vertex_count];
    }
    else if (gm_type == GMType::Skin) {
        SkinVertex vertices[vertex_count];
    }
    
    u16 indices[index_count];
    u16 iib[vertex_count];
    s32 has_physique;
    
    if (has_physique > 0) {
        s32 physique_vertices[vertex_list_count];
    }
    
    s32 has_material;
    
    if (has_material > 0) {
        s32 material_count;
        Material materials[material_count == 0 ? 1 : material_count];
    }
    
    s32 material_block_count;
    MaterialBlock material_blocks[material_block_count];
};

struct GMObject {
    GMType gm_type;
    s32 used_bone_count;
    s32 used_bones[used_bone_count];
    s32 oid;
    s32 parent_id;
    
    if (parent_id != -1) {
        GMType parent_gm_type;
    }
    
    Transform transform;
    Geometry<gm_type> geometry;
};

struct Group {
    s32 object_count;
    GMObject objects[object_count];
};

struct MotionAttribute {
    u32 type;
    s32 sound_id;
    float frame;
};

fn formatted_name(str name){
    for(auto i = 0, i < std::string::length(name), i+=1) {
        name[i] = name[i] ^ '\xCD';
    }
    return name;
};

struct O3D {
    u8 name_length;
    char name[name_length] [[format("formatted_name")]];
    s32 version;
    s32 oid;
    Vec3 forces[version >= 22 ? 4 : 2];
    float scrl_u;
    float scrl_v;
    u8 unused[16];
    Vec3 bbmin;
    Vec3 bbmax;
    float perslerp;
    s32 frame_count;
    s32 event_count;
    Vec3 events[event_count];
    s32 is_collision;
    
    if (is_collision > 0) {
        Geometry<GMType::Normal> coll_obj;
    }
    
    s32 lod;
    s32 bone_count;
    
    if (bone_count > 0) {
        Transform base_bones[bone_count];
        Transform base_inv_bones[bone_count];
        
        if (frame_count > 0) {
            TMAnimation tm_animation;
        }
        
        s32 send_vs;
    }
    
    s32 pool_size;
    Group groups[lod > 0 ? 3 : 1];
    
    if(version >= 21) {
        s32 attribute_count;
        if(attribute_count == frame_count) {
            MotionAttribute motion_attributes[frame_count];
        }
    }
};

O3D o3d @ 0x00;

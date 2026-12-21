namespace scene_gltf;

import std;
import .internal.scene_gltf_core;

struct GltfAsset {
    ok:               bool = false,
    rc:               i64  = 0,
    version:          i64  = 0,
    json_chunk_bytes: i64  = 0,
    total_bytes:      i64  = 0,
}

inline fn gltf_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_glb_magic"; }
    if rc == 2 { return "unsupported_gltf_version"; }
    if rc == 3 { return "invalid_glb_length_or_alignment"; }
    if rc == 4 { return "missing_leading_json_chunk"; }
    return "unknown_error";
}

inline fn build_glb_fixture(magic_ok: bool, version: i64, json_bytes: i64, bad_chunk_type: bool) -> u8[>..] {
    return scene_gltf_core::build_glb(magic_ok, version, json_bytes, bad_chunk_type);
}

inline fn load_asset(data: const u8[:]) -> GltfAsset {
    if data.len < 20 || data[0] != 103 || data[1] != 108 || data[2] != 84 || data[3] != 70 {
        return GltfAsset { ok: false, rc: 1, .. };
    }
    let ver = scene_gltf_core::u32_le(data, 4);
    if ver != 2 {
        return GltfAsset { ok: false, rc: 2, .. };
    }
    let total = scene_gltf_core::u32_le(data, 8);
    let c_len = scene_gltf_core::u32_le(data, 12);
    if total != data.len || c_len <= 0 || (c_len & 3) != 0 || 20 + c_len > data.len {
        return GltfAsset { ok: false, rc: 3, .. };
    }
    if data[16] != 74 || data[17] != 83 || data[18] != 79 || data[19] != 78 {
        return GltfAsset { ok: false, rc: 4, .. };
    }
    return GltfAsset { ok: true, rc: 0, version: ver, json_chunk_bytes: c_len, total_bytes: total };
}

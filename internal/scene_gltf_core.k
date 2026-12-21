namespace scene_gltf_core;

import std;

inline fn u32_le(b: const u8[:], off: i64) -> i64 {
    if off < 0 || off + 4 > b.len { return 0; }
    let s = b[off..off + 4];
    return (s[0] as i64) | ((s[1] as i64) << 8) | ((s[2] as i64) << 16) | ((s[3] as i64) << 24);
}

inline fn push_u32_le(out: u8[>..]&, v: i64) {
    out.push((v & 255) as u8);
    out.push(((v >> 8) & 255) as u8);
    out.push(((v >> 16) & 255) as u8);
    out.push(((v >> 24) & 255) as u8);
}

inline fn build_glb(magic_ok: bool, version: i64, json_bytes: i64, bad_chunk_type: bool) -> u8[>..] {
    var out: u8[>..] = [];
    if magic_ok { out.append("glTF"); } else { out.append("XXXX"); }
    push_u32_le(out, version);
    push_u32_le(out, 20 + json_bytes);
    push_u32_le(out, json_bytes);
    if bad_chunk_type { out.append("BIN "); } else { out.append("JSON"); }
    for _ in 0..json_bytes {
        out.push(32);
    }
    return out;
}

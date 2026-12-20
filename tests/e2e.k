import std;
import scene_gltf from "..";

fn main() {
    let glb = scene_gltf::build_glb_fixture(true, 2, 8, false);
    let r = scene_gltf::load_asset(glb[..]);
    assert(r.ok && r.version == 2 && r.json_chunk_bytes == 8 && r.total_bytes == 28);

    let bad = scene_gltf::build_glb_fixture(true, 1, 8, false);
    let e = scene_gltf::load_asset(bad[..]);
    assert(!e.ok && e.rc == 2);
    assert(scene_gltf::gltf_diagnostic(e.rc) == "unsupported_gltf_version");
    assert(scene_gltf::gltf_diagnostic(0) == "ok");
    assert(scene_gltf::gltf_diagnostic(1) == "invalid_glb_magic");
    assert(scene_gltf::gltf_diagnostic(2) == "unsupported_gltf_version");
    assert(scene_gltf::gltf_diagnostic(3) == "invalid_glb_length_or_alignment");
    assert(scene_gltf::gltf_diagnostic(4) == "missing_leading_json_chunk");
    assert(scene_gltf::gltf_diagnostic(99) == "unknown_error");
    let cov_r_1 = scene_gltf::load_asset("");
    assert(!cov_r_1.ok && cov_r_1.rc == 1);
    let cov_un = scene_gltf::build_glb_fixture(true, 2, 6, false);
    let cov_e3 = scene_gltf::load_asset(cov_un[..]);
    assert(!cov_e3.ok && cov_e3.rc == 3);
    let cov_bc = scene_gltf::build_glb_fixture(true, 2, 8, true);
    let cov_e4 = scene_gltf::load_asset(cov_bc[..]);
    assert(!cov_e4.ok && cov_e4.rc == 4);
    print("E2E OK");
}

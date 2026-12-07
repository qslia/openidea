$env:CARGO_PROFILE_RELEASE_CODEGEN_UNITS = "16"
$env:CARGO_PROFILE_RELEASE_LTO = "off"
pnpm tauri build --target x86_64-pc-windows-msvc --bundles nsis

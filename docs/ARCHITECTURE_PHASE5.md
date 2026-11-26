# SantientPHP 2D Game Framework — Phase Five (`v0.4.0`)

## Asset & Resource Management (`framework/assets/`)

Phase Five introduces a self-contained, zero-leak asset pipeline and native binary decoders:

- **`binary.sph`**: Null-byte-safe `SpByteBuf` and `SpByteReader` backed by UCRT `fopen("rb")`/`fread`/`fseek`/`ftell` and 4-byte-padded `sph_alloc` slabs with `sp_byte_get`/`sp_byte_set`.
- **`image_decoders.sph`**: Pure-SPH decoders for **BMP** (24/32-bit), **TGA** (uncompressed type 2 & RLE type 10), and **PNG** (8-bit RGB/RGBA/Grayscale/GrayAlpha/Indexed + pure-SPH zlib/DEFLATE stored/fixed/dynamic Huffman inflater + scanline unfiltering), plus `sp_encode_bmp_file`.
- **`audio_decoder.sph`**: Pure-SPH **WAV** RIFF/WAVE PCM decoder supporting 8/16/24-bit mono/stereo normalized to 16-bit signed PCM (`*i16`).
- **`font_asset.sph`**: `SpBitmapFont` supporting uniform grid atlases and BMFont `.fnt` text glyph metrics + `sp_bfont_measure_text`.
- **`data_assets.sph`**: `SpSpriteSheetAsset`, `SpAnimDefAsset` (`.spanim`), and `SpShaderSourceAsset`.
- **`asset_manager.sph`**: Central `SpAssetManager` with path normalization, duplicate-load prevention, generational `SpAssetHandle`, reference counting (`retain`/`release`), dependency graph edges (`sp_asset_add_dep`), memory budget accounting, built-in 16x16 checkerboard placeholder fallback, and dev-mode hot reloading (`GetFileAttributesExA` mtime polling -> staging decode -> atomic swap -> deferred old-resource destruction).


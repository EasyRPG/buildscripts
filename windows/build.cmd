:: Builds the dependencies for EasyRPG Player

call helper\prepare.cmd || exit /b 1

:: Build 32-bit libraries
:: Using [core] everywhere to prevent surprises when new default-features are
:: added to libraries.
vcpkg install --triplet x86-windows-static --recurse^
 libpng[core] expat[core] pixman[core] freetype[core,zlib] harfbuzz[freetype]^
 libvorbis[core] libsndfile[core] wildmidi[core] libxmp[core]^
 speexdsp[core] mpg123[core] opusfile[core] fluidsynth[core]^
 inih[cpp] lhasa-easyrpg[core]^
 ffmpeg[core,avcodec,avformat,swresample]^
 sdl3[core] icu-easyrpg[core] nlohmann-json[core] fmt[core]

:: Build 64-bit libraries
vcpkg install --triplet x64-windows-static --recurse^
 libpng[core] expat[core] pixman[core] freetype[core,zlib] harfbuzz[freetype]^
 libvorbis[core] libsndfile[core] wildmidi[core] libxmp[core]^
 speexdsp[core] mpg123[core] opusfile[core] fluidsynth[core]^
 inih[cpp] lhasa-easyrpg[core]^
 ffmpeg[core,avcodec,avformat,swresample]^
 sdl3[core] icu-easyrpg[core] nlohmann-json[core] fmt[core]

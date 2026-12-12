# Cross build from macOS (or Linux) with clang and the mingw-w64 runtime:
#   cmake -B build-mingw -DCMAKE_TOOLCHAIN_FILE=cmake/mingw-clang.cmake -DCMAKE_BUILD_TYPE=Release
#   cmake --build build-mingw --target ViceHook
# MINGW_SYSROOT (default: Homebrew's mingw-w64) and LLVM_BIN (default: Homebrew's llvm) can be set.
set(CMAKE_SYSTEM_NAME Windows)
set(CMAKE_SYSTEM_PROCESSOR x86_64)
# The toolchain root (holding x86_64-w64-mingw32/ and lib/gcc/): clang's MinGW driver finds the
# libstdc++ headers and GCC's runtime libraries from there.
if(NOT DEFINED MINGW_SYSROOT)
  set(MINGW_SYSROOT /opt/homebrew/opt/mingw-w64/toolchain-x86_64)
endif()
if(NOT DEFINED LLVM_BIN)
  set(LLVM_BIN /opt/homebrew/opt/llvm/bin)
endif()
set(CMAKE_C_COMPILER ${LLVM_BIN}/clang)
set(CMAKE_CXX_COMPILER ${LLVM_BIN}/clang++)
set(CMAKE_RC_COMPILER ${LLVM_BIN}/llvm-rc)
set(CMAKE_C_COMPILER_TARGET x86_64-w64-windows-gnu)
set(CMAKE_CXX_COMPILER_TARGET x86_64-w64-windows-gnu)
set(CMAKE_SYSROOT ${MINGW_SYSROOT})
set(CMAKE_FIND_ROOT_PATH ${MINGW_SYSROOT})
set(CMAKE_FIND_ROOT_PATH_MODE_PROGRAM NEVER)
set(CMAKE_FIND_ROOT_PATH_MODE_LIBRARY ONLY)
set(CMAKE_FIND_ROOT_PATH_MODE_INCLUDE ONLY)
set(CMAKE_EXE_LINKER_FLAGS_INIT "-fuse-ld=lld")
set(CMAKE_SHARED_LINKER_FLAGS_INIT "-fuse-ld=lld")

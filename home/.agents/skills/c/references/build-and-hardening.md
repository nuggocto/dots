# C builds, sanitizers, and hardening

Read this reference when changing compiler flags, build files, CI, sanitizer or
fuzzing setup, or release configuration. Confirm each flag against the
supported compiler versions; GCC and Clang differ in a few places.

## Warnings

Example for a new C23 target. Match the repository's dialect and warning policy:

```sh
-std=c23 -Wall -Wextra -Wpedantic -Wconversion -Wsign-conversion -Wshadow \
-Wformat=2 -Wimplicit-fallthrough -Wvla -Wstrict-prototypes \
-Wmissing-prototypes -Wswitch-enum
```

- Turn warnings into errors (`-Werror`) in CI, not necessarily for local
  experiments. Pin the compiler version in CI so a new release's warnings do not
  break unrelated changes.
- Suppress a warning only at the narrowest scope, with a comment explaining why
  the code is correct.

## Sanitizers

- AddressSanitizer and UndefinedBehaviorSanitizer together for tests:
  `-g -O1 -fsanitize=address,undefined -fno-omit-frame-pointer
  -fno-sanitize-recover=all`.
- ThreadSanitizer in a separate build: `-g -O1 -fsanitize=thread`. It cannot be
  combined with ASan.
- MemorySanitizer (`-fsanitize=memory`, Clang only) needs every linked library
  instrumented; otherwise it reports false positives.
- Use the project's required CI checks. For local work, select the sanitizer
  and test target that exercise the changed behavior.

## Fuzzing

- When adding a libFuzzer harness, write a `LLVMFuzzerTestOneInput(const uint8_t *data, size_t size)` entry
  point per parser or decoder, build with
  `clang -g -O1 -fsanitize=fuzzer,address`, and seed it with real inputs.
- Bound input size and recursion inside the harness so the fuzzer finds bugs,
  not timeouts.
- Keep a corpus directory and every crashing input as a regression test that
  runs in the normal suite.

## Hardening release builds

Example for a compatible x86 Linux executable. Check target, linker, libc,
and compiler support before adopting any of these flags.

```sh
-O2 -D_FORTIFY_SOURCE=3 -fstack-protector-strong -fstack-clash-protection \
-fcf-protection=full -ftrivial-auto-var-init=zero -fstrict-flex-arrays=3 \
-fPIE -pie -Wl,-z,relro,-z,now
```

- `_FORTIFY_SOURCE` needs optimization (`-O1` or higher) to take effect.
- `-fcf-protection` is x86-specific; use `-mbranch-protection=standard` on
  AArch64.
- GCC also offers `-fhardened`, which enables a similar set in one flag; check
  what it expands to with the pinned GCC before relying on it.
- `-ftrivial-auto-var-init=zero` hides uninitialized reads at runtime; keep
  `-Wall -Wextra`, MSan, and analyzers so those bugs are still found and fixed.
- Follow the OpenSSF compiler hardening guide for the full rationale and
  platform notes.

## Static analysis

- `clang-tidy` with the repository's `.clang-tidy`, driven by
  `compile_commands.json`. Enable checks deliberately rather than all of them.
- GCC's `-fanalyzer` for path-sensitive leak, use-after-free, and NULL
  findings. Confirm each finding before changing code.
- `clang-format` with the repository's `.clang-format`; format only touched
  code during unrelated changes.

## Build systems

- Follow the repository's build system (Make, CMake with Ninja, Meson, or a
  build script). Keep flags in one place rather than scattered per target.
- Generate `compile_commands.json` (`CMAKE_EXPORT_COMPILE_COMMANDS=ON`, Meson
  does it by default, or a compilation database generator for Make) so clangd
  and clang-tidy see the real flags.
- A unity build compiles one `.c` file that includes the others. It is simple
  and fast to rebuild fully; keep every included file `static`-clean so names do
  not collide.
- `mold` speeds up linking and `sccache` or `ccache` speeds up rebuilds; both are
  optional and must not change the output.

## Tools

- **Build.** a `build.sh` unity build for your own programs, Meson for
  libraries and cross-platform projects, CMake with Ninja when the project must
  fit the wider CMake ecosystem, and Make for small projects. Follow whatever
  the repository already uses.
- **Compilers.** Exercise both GCC and Clang for portability changes when
  the project supports both.
- **Editor.** clangd with `compile_commands.json` (CMake export, Meson's build
  directory, or `bear -- make` for Make).
- **Analysis.** `clang-tidy`, GCC's `-fanalyzer`, and `clang-format`.
- **Runtime checks.** ASan, UBSan, and TSan; Valgrind when the program cannot be
  rebuilt with sanitizers; heaptrack for allocation profiling.
- **Debugging.** gdb or lldb, RAD Debugger (preliminary Linux x64 support), and
  `rr` for record-and-replay of flaky failures after confirming it works on the
  machine's CPU.
- **Profiling.** `perf` with Hotspot for sampling, Tracy for instrumented frame
  and zone profiling.
- **Fuzzing.** libFuzzer, built into Clang.
- **Build speed.** `mold` for linking and `sccache` for cached rebuilds; neither
  may change the output.

## Sources

- OpenSSF guide:
  `https://best.openssf.org/Compiler-Hardening-Guides/Compiler-Options-Hardening-Guide-for-C-and-C++.html`
- Clang sanitizers: `https://clang.llvm.org/docs/UsersManual.html#controlling-code-generation`
- libFuzzer: `https://llvm.org/docs/LibFuzzer.html`
- GCC options: `https://gcc.gnu.org/onlinedocs/gcc/Option-Summary.html`

# RR External

Run `build_rr_external.bat` from this folder to build `RRExternal.exe`.
The build requires the Visual Studio x64 C++ tools. Intermediate objects are
written to `build/obj/`.

- `src/app/` contains the entry point, logging, and settings storage.
- `src/ui/` contains the overlay, scene drawing, and settings menu.
- `src/unity/` contains Unity discovery, data readers, and offset loading.
- `src/memory/` contains the read-only interface, managed collection readers, and optional float writer.
- `src/driver/` contains the driver client and adapter.
- `driver/` contains the bundled driver and startup script.
- `scripts/`, `offset_tools/`, and `generated/` support offset refresh at launch.

Keep the executable in the project root with its runtime folders. Launching it
requires Python on PATH and the .NET runtime used by the bundled dumper. The
working offset cache is stored in `.offset_cache/`; the application recreates
it from the installed game files when needed.


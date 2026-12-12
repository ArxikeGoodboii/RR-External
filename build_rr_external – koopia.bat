@echo off
setlocal
cd /d "%~dp0"

set "VS="
for %%P in (
    "C:\Program Files\Microsoft Visual Studio\18\Community"
    "C:\Program Files\Microsoft Visual Studio\18\Professional"
    "C:\Program Files\Microsoft Visual Studio\2022\Community"
    "C:\Program Files\Microsoft Visual Studio\2022\Professional"
) do if not defined VS if exist "%%~P\VC\Auxiliary\Build\vcvars64.bat" set "VS=%%~P"
if not defined VS (
    echo [ERROR] Visual Studio x64 C++ tools not found.
    exit /b 1
)
call "%VS%\VC\Auxiliary\Build\vcvars64.bat" >nul
if errorlevel 1 exit /b 1

if not exist build\obj mkdir build\obj
if not exist build\obj exit /b 1
cl /nologo /std:c++20 /Zc:char8_t- /DNOMINMAX /EHsc /W4 /DSTUDY_IMGUI ^
    /I. /Isrc/app /Isrc/ui /Isrc/unity /Isrc/memory /Isrc/driver ^
    /Ideps/imgui /Ideps/imgui/backends /DUNICODE /D_UNICODE /DWIN32_LEAN_AND_MEAN ^
    /Fo:build\obj\ /Fe:RRExternal.exe ^
    src/app/main.cpp src/app/logging.cpp src/app/settings_config.cpp ^
    src/ui/overlay.cpp src/ui/settings_menu.cpp src/ui/scene.cpp ^
    src/unity/unity_reader.cpp src/unity/unity_roots.cpp src/unity/unity_rig.cpp src/unity/container_reveal.cpp ^
    src/driver/driver_memory.cpp src/driver/driver_reader.cpp src/driver/process_discovery.cpp ^
    deps/imgui/imgui.cpp deps/imgui/imgui_draw.cpp deps/imgui/imgui_tables.cpp deps/imgui/imgui_widgets.cpp ^
    deps/imgui/backends/imgui_impl_dx11.cpp deps/imgui/backends/imgui_impl_win32.cpp ^
    /link /SUBSYSTEM:WINDOWS /MANIFESTUAC:"level='requireAdministrator' uiAccess='false'" ^
    d3d11.lib dxgi.lib d2d1.lib dwrite.lib dwmapi.lib user32.lib gdi32.lib FltLib.lib psapi.lib advapi32.lib
if errorlevel 1 exit /b 1
echo Built RRExternal.exe

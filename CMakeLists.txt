cmake_minimum_required(VERSION 3.24)
project(SmoothScale VERSION 0.10.0 LANGUAGES CXX)
set(CMAKE_CXX_STANDARD 20)
set(CMAKE_CXX_STANDARD_REQUIRED ON)
# GCC's strict-aliasing optimisation breaks C++/WinRT object assignment (crashed on Start).
if(MINGW)
  add_compile_options(-fno-strict-aliasing)
endif()

add_library(core INTERFACE)
target_include_directories(core INTERFACE src)
target_compile_definitions(core INTERFACE UNICODE _UNICODE NOMINMAX WIN32_LEAN_AND_MEAN _WIN32_WINNT=0x0A00)

add_library(gpu STATIC src/gpu/device.cpp)
target_link_libraries(gpu PUBLIC core d3d11 dxgi d3dcompiler)

add_library(capture STATIC src/capture/capture.cpp)
target_link_libraries(capture PUBLIC core d3d11)
# MSVC finds C++/WinRT in the Windows SDK; MinGW needs its headers passed in.
if(CPPWINRT_INCLUDE)
  target_include_directories(capture SYSTEM PUBLIC ${CPPWINRT_INCLUDE})
endif()
if(MSVC)
  target_link_libraries(capture PUBLIC windowsapp)
else()
  target_link_libraries(capture PUBLIC runtimeobject ole32 oleaut32)
endif()

add_library(interp STATIC src/interp/interp.cpp)
target_link_libraries(interp PUBLIC core d3d11 d3dcompiler)
add_executable(interp_test tests/test_interp.cpp)
target_link_libraries(interp_test PRIVATE interp)
if(MINGW)
  target_link_options(interp_test PRIVATE -static)
endif()
add_test(NAME interpolation COMMAND interp_test)

add_library(hub STATIC src/hub/hub.cpp src/hub/engine.cpp)
target_link_libraries(hub PUBLIC core advapi32 powrprof)

add_executable(SmoothScale WIN32 src/app/main.cpp src/app/engine_window.cpp)
target_link_libraries(SmoothScale PRIVATE hub interp capture gpu user32 gdi32 dwmapi winmm shell32)

enable_testing()
add_executable(core_tests tests/test_core.cpp)
target_link_libraries(core_tests PRIVATE core)
add_test(NAME core COMMAND core_tests)

if(MINGW)
  target_link_options(SmoothScale PRIVATE -municode -static)
  target_link_options(core_tests PRIVATE -static)
endif()

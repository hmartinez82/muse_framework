
if (OS_IS_WIN)
  if (MUSE_USE_VCPKG_DEPS)
    message(STATUS "Using vcpkg dependencies on Windows")
    if (DEFINED VCPKG_INSTALLED_DIR AND DEFINED VCPKG_TARGET_TRIPLET)
      set(DEPENDENCIES_DIR ${VCPKG_INSTALLED_DIR}/${VCPKG_TARGET_TRIPLET})
      set(DEPENDENCIES_LIB_DIR ${DEPENDENCIES_DIR}/lib)
      set(DEPENDENCIES_INC ${DEPENDENCIES_DIR}/include)
    endif()
  else()
    include(FetchContent)
    FetchContent_Declare(
      musescore_prebuild_win_deps
      GIT_REPOSITORY https://github.com/musescore/musescore_prebuild_win_deps.git
      GIT_TAG        HEAD
    )
    FetchContent_MakeAvailable(musescore_prebuild_win_deps)
    set(DEPENDENCIES_DIR ${musescore_prebuild_win_deps_SOURCE_DIR})
    set(DEPENDENCIES_LIB_DIR ${DEPENDENCIES_DIR}/libx64)
    set(DEPENDENCIES_INC ${DEPENDENCIES_DIR}/include)
  endif()
endif(OS_IS_WIN)

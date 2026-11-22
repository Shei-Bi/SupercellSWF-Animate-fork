# SC Flash
if(WIN32)
    # Workshop-Core's MSVC helper invokes flatc at configure time with execute_process,
    # so it needs an executable path rather than the flatbuffers::flatc target name.
    find_program(FLATBUFFERS_FLATC_EXECUTABLE
        NAMES flatc
        HINTS
            "${VCPKG_INSTALLED_DIR}/${VCPKG_HOST_TRIPLET}/tools/flatbuffers"
            "${VCPKG_INSTALLED_DIR}/${VCPKG_TARGET_TRIPLET}/tools/flatbuffers"
        REQUIRED
    )
endif()

FetchContent_Declare(
    SupercellFlash
    GIT_REPOSITORY https://github.com/sc-workshop/SupercellFlash.git
    GIT_TAG main
)
FetchContent_MakeAvailable(SupercellFlash)

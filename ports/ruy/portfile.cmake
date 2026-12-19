
vcpkg_from_github(
    OUT_SOURCE_PATH SOURCE_PATH
    REPO google/ruy
    REF f63268d9c3acd2c44d938cb92e73d0295ab44f8c
    SHA512 984a354c1a19393d66e232a4928c9318f9190cbcf389fb681bd86f8d245702407ac759013509ff7f5ebece148a07ffba26c046f2393e7b7fb7586e990481c5be
    HEAD_REF master
    PATCHES
)

vcpkg_cmake_configure(
    SOURCE_PATH "${SOURCE_PATH}"
    OPTIONS
        -DRUY_MINIMAL_BUILD=ON
        -DRUY_FIND_CPUINFO=ON
        -DRUY_ENABLE_INSTALL=ON
        -DRUY_PROFILER=OFF
)

vcpkg_cmake_install()
vcpkg_copy_pdbs()
vcpkg_fixup_pkgconfig()
vcpkg_cmake_config_fixup(CONFIG_PATH "lib/cmake/${PORT}")

file(REMOVE_RECURSE "${CURRENT_PACKAGES_DIR}/debug/share"
                    "${CURRENT_PACKAGES_DIR}/debug/include"
)

vcpkg_install_copyright(FILE_LIST "${SOURCE_PATH}/LICENSE")

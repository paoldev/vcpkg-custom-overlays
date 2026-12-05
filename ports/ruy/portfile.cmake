
vcpkg_from_github(
    OUT_SOURCE_PATH SOURCE_PATH
    REPO google/ruy
    REF 922de128296c181e812eba5a1038898e04b51253
    SHA512 4e33a8948b70723efd6809646fa2359d1df14b23d975fa6e5339f1929d382c63614488ab57a916335ae6ecf480fad007c655b5833cfffc2254563b0115622a0a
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

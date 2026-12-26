vcpkg_from_github(
  OUT_SOURCE_PATH
  SOURCE_PATH
  REPO uwerat/qwt
  REF "907846e0e981b216349156ee83b13208faae2934"
  FETCH_REF 6.2.0
  SHA512 e66c5d6442ecd7dee003d52d7d9724e01e9d6c4fc4e1bf76a77cbcd8b08d80b5dd1a751c84b3ad9440db797bf959302b5ce741f92d271c38de7c6b9bad39b2c8
  PATCHES
    config.patch
    fix_dll_install.patch
)

string(COMPARE EQUAL "${VCPKG_LIBRARY_LINKAGE}" "dynamic" IS_DYNAMIC)
set(OPTIONS "")
if(IS_DYNAMIC)
  list(APPEND OPTIONS "QWT_CONFIG+=QwtDll")
endif()
set(VCPKG_QMAKE_COMMAND "${CURRENT_INSTALLED_DIR}/tools/qt5/bin/qmake")
vcpkg_qmake_configure(
  SOURCE_PATH
  "${SOURCE_PATH}"
  QMAKE_OPTIONS
  ${OPTIONS}
  "CONFIG-=debug_and_release"
  "CONFIG+=create_prl"
  "CONFIG+=link_prl"
)
vcpkg_qmake_install()
vcpkg_copy_pdbs()

if(VCPKG_LIBRARY_LINKAGE STREQUAL "static")
  file(REMOVE_RECURSE "${CURRENT_PACKAGES_DIR}/bin"
       "${CURRENT_PACKAGES_DIR}/debug/bin"
  )
endif()

file(COPY "${CMAKE_CURRENT_LIST_DIR}/unofficial-qwt-config.cmake"
     DESTINATION "${CURRENT_PACKAGES_DIR}/share/unofficial-qwt"
)

vcpkg_install_copyright(FILE_LIST "${SOURCE_PATH}/COPYING")

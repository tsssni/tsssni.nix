{
  cmake,
  directx-shader-compiler,
  fetchFromGitHub,
  glm,
  lib,
  llvmPackages,
  lz4,
  ninja,
  stb,
  stdenv,
  xxhash,
}:
stdenv.mkDerivation (finalAttrs: {
  pname = "omm-sdk";
  version = "1.10.0";

  __structuredAttrs = true;
  strictDeps = true;

  src = fetchFromGitHub {
    owner = "NVIDIA-RTX";
    repo = "OMM";
    tag = finalAttrs.version;
    hash = "sha256-HSxuUfbZ74DJgHcCDq66yv/Sttgb04oYMLWZwesY/Sg=";
  };

  nativeBuildInputs = [
    cmake
    directx-shader-compiler
    ninja
  ];

  buildInputs = [
    glm
    lz4
    stb
    xxhash
  ]
  ++ lib.optionals stdenv.hostPlatform.isDarwin [
    llvmPackages.openmp
  ];

  postPatch = ''
    rm -rf external/ShaderMake
    cp -r ${
      fetchFromGitHub {
        owner = "NVIDIA-RTX";
        repo = "ShaderMake";
        rev = "3f01623a76b092ac127d2debd79a672f55d77665";
        hash = "sha256-SjnjqFFoSuIOZKYNVEaDs6QzfHRE7zpOgKleEwUMJ0s=";
      }
    } external/ShaderMake
    chmod -R u+w external/ShaderMake
    cp ${./external.cmake} external/CMakeLists.txt
    cp ${./omm-config.cmake.in} libraries/omm-lib/omm-config.cmake.in

    substituteInPlace libraries/omm-lib/CMakeLists.txt \
      --replace-fail \
        'target_link_libraries(''${OMM_LIB_TARGET_NAME} OpenMP::OpenMP_CXX)' \
        'target_link_libraries(''${OMM_LIB_TARGET_NAME} PRIVATE OpenMP::OpenMP_CXX)' \
      --replace-fail \
        'target_link_libraries(''${OMM_LIB_TARGET_NAME} glm::glm-header-only stb_lib xxHash::xxhash lz4)' \
        'target_link_libraries(''${OMM_LIB_TARGET_NAME} PRIVATE glm::glm-header-only stb_lib xxHash::xxhash lz4)' \
      --replace-fail \
        'target_include_directories(''${OMM_LIB_TARGET_NAME} PUBLIC "include")' \
        'target_include_directories(''${OMM_LIB_TARGET_NAME} PUBLIC $<BUILD_INTERFACE:''${CMAKE_CURRENT_SOURCE_DIR}/include> $<INSTALL_INTERFACE:include>)' \
      --replace-fail \
        'install (TARGETS ''${OMM_LIB_TARGET_NAME}' \
        'install(TARGETS ''${OMM_LIB_TARGET_NAME} EXPORT omm-targets'

    cat << 'EOF' >> libraries/omm-lib/CMakeLists.txt
    include(CMakePackageConfigHelpers)
    install(
        EXPORT omm-targets
        FILE omm-targets.cmake
        NAMESPACE omm::
        DESTINATION lib/cmake/omm
    )
    configure_package_config_file(
        ''${CMAKE_CURRENT_SOURCE_DIR}/omm-config.cmake.in
        ''${CMAKE_CURRENT_BINARY_DIR}/omm-config.cmake
        INSTALL_DESTINATION lib/cmake/omm
    )
    write_basic_package_version_file(
        ''${CMAKE_CURRENT_BINARY_DIR}/omm-version.cmake
        VERSION ''${PROJECT_VERSION}
        COMPATIBILITY SameMajorVersion
    )
    install(FILES
        ''${CMAKE_CURRENT_BINARY_DIR}/omm-config.cmake
        ''${CMAKE_CURRENT_BINARY_DIR}/omm-version.cmake
        DESTINATION lib/cmake/omm
    )
    EOF
  '';

  cmakeFlags = [
    "-DOMM_BUILD_BENCHMARK=OFF"
    "-DOMM_BUILD_VIEWER=OFF"
    "-DOMM_ENABLE_TESTS=OFF"
    "-DOMM_ENABLE_PRECOMPILED_SHADERS_DXIL=OFF"
    "-DOMM_ENABLE_PRECOMPILED_SHADERS_SPIRV=ON"
    "-DSHADERMAKE_FIND_DXC=OFF"
    "-DSHADERMAKE_FIND_DXC_VK=ON"
  ];

  meta = {
    description = "NVIDIA Opacity Micro-Map SDK";
    homepage = "https://github.com/NVIDIA-RTX/OMM";
    license = lib.licenses.unfree;
    platforms = lib.platforms.linux ++ lib.platforms.darwin;
    hydraPlatforms = [ ];
  };
})

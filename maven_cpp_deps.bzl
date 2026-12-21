load("@bazel_tools//tools/build_defs/repo:http.bzl", "http_archive")
load("@bazel_tools//tools/build_defs/repo:utils.bzl", "maybe")

cc_library_headers = """cc_library(
    name = "headers",
    hdrs = glob(["**"]),
    includes = ["."],
    visibility = ["//visibility:public"],
)

filegroup(
    name = "header_files",
    srcs = glob(["**"]),
    visibility = ["//visibility:public"],
)
"""

cc_library_sources = """filegroup(
     name = "sources",
     srcs = glob(["**"]),
     visibility = ["//visibility:public"],
 )
 """

def __setup_bzlmodrio_studica_cpp_dependencies(mctx):
    maybe(
        http_archive,
        "bazelrio_com_studica_frc_studicalib-cpp_headers",
        url = "https://dev.studica.com/maven/release/2027/com/studica/frc/StudicaLib-cpp/2027.0.0-alpha-1/StudicaLib-cpp-2027.0.0-alpha-1-headers.zip",
        sha256 = "10947847d15946ea641266b7e1e186db413f33befb5f2958cfb2f385132439d0",
        build_file_content = cc_library_headers,
    )
    maybe(
        http_archive,
        "bazelrio_com_studica_frc_studicalib-cpp_windowsx86-64",
        url = "https://dev.studica.com/maven/release/2027/com/studica/frc/StudicaLib-cpp/2027.0.0-alpha-1/StudicaLib-cpp-2027.0.0-alpha-1-windowsx86-64.zip",
        sha256 = "082927a2837473d10755d1d0e700cbdcbc3f48c1ceb249146a877f7e2c851915",
        build_file = "@bzlmodrio-studica//private/cpp/StudicaLib-cpp:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_com_studica_frc_studicalib-cpp_windowsx86-64static",
        url = "https://dev.studica.com/maven/release/2027/com/studica/frc/StudicaLib-cpp/2027.0.0-alpha-1/StudicaLib-cpp-2027.0.0-alpha-1-windowsx86-64static.zip",
        sha256 = "efd0a5261b182aa2bcd4a52d7e051928da208bbe1e965d3055ad55e149bc1604",
        build_file = "@bzlmodrio-studica//private/cpp/StudicaLib-cpp:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_com_studica_frc_studicalib-cpp_linuxarm64",
        url = "https://dev.studica.com/maven/release/2027/com/studica/frc/StudicaLib-cpp/2027.0.0-alpha-1/StudicaLib-cpp-2027.0.0-alpha-1-linuxarm64.zip",
        sha256 = "409e4fe4ca9095d89720e9d081c4faea1733f3b199cf5acb482331690cb8ff51",
        build_file = "@bzlmodrio-studica//private/cpp/StudicaLib-cpp:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_com_studica_frc_studicalib-cpp_linuxarm64static",
        url = "https://dev.studica.com/maven/release/2027/com/studica/frc/StudicaLib-cpp/2027.0.0-alpha-1/StudicaLib-cpp-2027.0.0-alpha-1-linuxarm64static.zip",
        sha256 = "aa951b5676070fd5cc954b1106a43d13c3bc1a77d33265e5d8c1c4019a268d19",
        build_file = "@bzlmodrio-studica//private/cpp/StudicaLib-cpp:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_com_studica_frc_studicalib-cpp_linuxx86-64",
        url = "https://dev.studica.com/maven/release/2027/com/studica/frc/StudicaLib-cpp/2027.0.0-alpha-1/StudicaLib-cpp-2027.0.0-alpha-1-linuxx86-64.zip",
        sha256 = "9f5b704053dcc97b438dc6a0e56cea0426d9eb8ecf37f42b2b49a2fa8574ff71",
        build_file = "@bzlmodrio-studica//private/cpp/StudicaLib-cpp:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_com_studica_frc_studicalib-cpp_linuxx86-64static",
        url = "https://dev.studica.com/maven/release/2027/com/studica/frc/StudicaLib-cpp/2027.0.0-alpha-1/StudicaLib-cpp-2027.0.0-alpha-1-linuxx86-64static.zip",
        sha256 = "adaae7136bddba4cd45cb6a8dcb1e6bf1da4d327e7fb9b134d985e47d8738802",
        build_file = "@bzlmodrio-studica//private/cpp/StudicaLib-cpp:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_com_studica_frc_studicalib-cpp_linuxsystemcore",
        url = "https://dev.studica.com/maven/release/2027/com/studica/frc/StudicaLib-cpp/2027.0.0-alpha-1/StudicaLib-cpp-2027.0.0-alpha-1-linuxsystemcore.zip",
        sha256 = "825beaff93b4e08b7c13628223527a0dc05339e7a38ccb3b7149c8b5be7ce3a9",
        build_file = "@bzlmodrio-studica//private/cpp/StudicaLib-cpp:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_com_studica_frc_studicalib-cpp_linuxsystemcorestatic",
        url = "https://dev.studica.com/maven/release/2027/com/studica/frc/StudicaLib-cpp/2027.0.0-alpha-1/StudicaLib-cpp-2027.0.0-alpha-1-linuxsystemcorestatic.zip",
        sha256 = "b6f515c99cf6a64ba519df9ee7fd0d1a6564dda7ca42559e8502bf27a6463b1c",
        build_file = "@bzlmodrio-studica//private/cpp/StudicaLib-cpp:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_com_studica_frc_studicalib-cpp_osxuniversal",
        url = "https://dev.studica.com/maven/release/2027/com/studica/frc/StudicaLib-cpp/2027.0.0-alpha-1/StudicaLib-cpp-2027.0.0-alpha-1-osxuniversal.zip",
        sha256 = "cbb5511c144903d3b09f50766611f92f9d17d4399e846f56e1fe95fc4277b1af",
        build_file = "@bzlmodrio-studica//private/cpp/StudicaLib-cpp:shared.BUILD.bazel",
        patch_cmds = [
            "install_name_tool -id @rpath/libStudicaLib.dylib osx/universal/shared/libStudicaLib.dylib",
            "install_name_tool -change libStudicaLibDriver.dylib @rpath/libStudicaLibDriver.dylib osx/universal/shared/libStudicaLib.dylib",
            "install_name_tool -change libdatalog.dylib @rpath/libdatalog.dylib osx/universal/shared/libStudicaLib.dylib",
            "install_name_tool -change libdrivers.dylib @rpath/libdrivers.dylib osx/universal/shared/libStudicaLib.dylib",
            "install_name_tool -change libfields.dylib @rpath/libfields.dylib osx/universal/shared/libStudicaLib.dylib",
            "install_name_tool -change libntcore.dylib @rpath/libntcore.dylib osx/universal/shared/libStudicaLib.dylib",
            "install_name_tool -change libtelemetry.dylib @rpath/libtelemetry.dylib osx/universal/shared/libStudicaLib.dylib",
            "install_name_tool -change libtunables.dylib @rpath/libtunables.dylib osx/universal/shared/libStudicaLib.dylib",
            "install_name_tool -change libwpiHal.dylib @rpath/libwpiHal.dylib osx/universal/shared/libStudicaLib.dylib",
            "install_name_tool -change libwpilibc.dylib @rpath/libwpilibc.dylib osx/universal/shared/libStudicaLib.dylib",
            "install_name_tool -change libwpimath.dylib @rpath/libwpimath.dylib osx/universal/shared/libStudicaLib.dylib",
            "install_name_tool -change libwpinet.dylib @rpath/libwpinet.dylib osx/universal/shared/libStudicaLib.dylib",
            "install_name_tool -change libwpiutil.dylib @rpath/libwpiutil.dylib osx/universal/shared/libStudicaLib.dylib",
        ],
    )
    maybe(
        http_archive,
        "bazelrio_com_studica_frc_studicalib-cpp_osxuniversalstatic",
        url = "https://dev.studica.com/maven/release/2027/com/studica/frc/StudicaLib-cpp/2027.0.0-alpha-1/StudicaLib-cpp-2027.0.0-alpha-1-osxuniversalstatic.zip",
        sha256 = "0497629ff34cc51e1fc14a3dfaa57a1f47a1b99d3ffe4d9cc1d35d3916af68ad",
        build_file = "@bzlmodrio-studica//private/cpp/StudicaLib-cpp:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_com_studica_frc_studicalib-driver_headers",
        url = "https://dev.studica.com/maven/release/2027/com/studica/frc/StudicaLib-driver/2027.0.0-alpha-1/StudicaLib-driver-2027.0.0-alpha-1-headers.zip",
        sha256 = "0200720910c1be197914f7a87481454d49e3586446e3cd0f7bb92cf67815081e",
        build_file_content = cc_library_headers,
    )
    maybe(
        http_archive,
        "bazelrio_com_studica_frc_studicalib-driver_windowsx86-64",
        url = "https://dev.studica.com/maven/release/2027/com/studica/frc/StudicaLib-driver/2027.0.0-alpha-1/StudicaLib-driver-2027.0.0-alpha-1-windowsx86-64.zip",
        sha256 = "09693ff31bed55de77dac951257e929373ef8c1217641bc5de82ced81956f11e",
        build_file = "@bzlmodrio-studica//private/cpp/StudicaLib-driver:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_com_studica_frc_studicalib-driver_windowsx86-64static",
        url = "https://dev.studica.com/maven/release/2027/com/studica/frc/StudicaLib-driver/2027.0.0-alpha-1/StudicaLib-driver-2027.0.0-alpha-1-windowsx86-64static.zip",
        sha256 = "5700e0b329012a9505b14c2ea567c6a073efbf2799bb56e6f56ba397caa5c998",
        build_file = "@bzlmodrio-studica//private/cpp/StudicaLib-driver:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_com_studica_frc_studicalib-driver_linuxarm64",
        url = "https://dev.studica.com/maven/release/2027/com/studica/frc/StudicaLib-driver/2027.0.0-alpha-1/StudicaLib-driver-2027.0.0-alpha-1-linuxarm64.zip",
        sha256 = "a2bdba0f2110db995fa0bd11cf60cb6cff938347f1f81aaba12a3f160773056c",
        build_file = "@bzlmodrio-studica//private/cpp/StudicaLib-driver:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_com_studica_frc_studicalib-driver_linuxarm64static",
        url = "https://dev.studica.com/maven/release/2027/com/studica/frc/StudicaLib-driver/2027.0.0-alpha-1/StudicaLib-driver-2027.0.0-alpha-1-linuxarm64static.zip",
        sha256 = "01a8827d7e0c8000bc9d3ab342a13e80b135b9e2ba28a4a20561ff602740c27f",
        build_file = "@bzlmodrio-studica//private/cpp/StudicaLib-driver:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_com_studica_frc_studicalib-driver_linuxx86-64",
        url = "https://dev.studica.com/maven/release/2027/com/studica/frc/StudicaLib-driver/2027.0.0-alpha-1/StudicaLib-driver-2027.0.0-alpha-1-linuxx86-64.zip",
        sha256 = "cfd9615f7b0a36a1e84b01cec69510616b84d5d146f99835c4f8fa3dc9fb40e1",
        build_file = "@bzlmodrio-studica//private/cpp/StudicaLib-driver:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_com_studica_frc_studicalib-driver_linuxx86-64static",
        url = "https://dev.studica.com/maven/release/2027/com/studica/frc/StudicaLib-driver/2027.0.0-alpha-1/StudicaLib-driver-2027.0.0-alpha-1-linuxx86-64static.zip",
        sha256 = "608da66970bfc0026886284e9d081b549d2c4bb6bbcb0d7b1ce621529ee92676",
        build_file = "@bzlmodrio-studica//private/cpp/StudicaLib-driver:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_com_studica_frc_studicalib-driver_linuxsystemcore",
        url = "https://dev.studica.com/maven/release/2027/com/studica/frc/StudicaLib-driver/2027.0.0-alpha-1/StudicaLib-driver-2027.0.0-alpha-1-linuxsystemcore.zip",
        sha256 = "3df97d87c838de6feb6d83fe160ea54ce3a38ffcafd21e612c69e72129d0a651",
        build_file = "@bzlmodrio-studica//private/cpp/StudicaLib-driver:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_com_studica_frc_studicalib-driver_linuxsystemcorestatic",
        url = "https://dev.studica.com/maven/release/2027/com/studica/frc/StudicaLib-driver/2027.0.0-alpha-1/StudicaLib-driver-2027.0.0-alpha-1-linuxsystemcorestatic.zip",
        sha256 = "fa553b385b74ddf5e4bf75c4e402a65594a6f856b2a36d93d9ace5dda6cca475",
        build_file = "@bzlmodrio-studica//private/cpp/StudicaLib-driver:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_com_studica_frc_studicalib-driver_osxuniversal",
        url = "https://dev.studica.com/maven/release/2027/com/studica/frc/StudicaLib-driver/2027.0.0-alpha-1/StudicaLib-driver-2027.0.0-alpha-1-osxuniversal.zip",
        sha256 = "8983db8a7a4092e80ec7bdf8bfd34325fa9369519734abf0802bcb65ec5b6a59",
        build_file = "@bzlmodrio-studica//private/cpp/StudicaLib-driver:shared.BUILD.bazel",
        patch_cmds = [
            "install_name_tool -id @rpath/libStudicaLibDriver.dylib osx/universal/shared/libStudicaLibDriver.dylib",
            "install_name_tool -change libdatalog.dylib @rpath/libdatalog.dylib osx/universal/shared/libStudicaLibDriver.dylib",
            "install_name_tool -change libntcore.dylib @rpath/libntcore.dylib osx/universal/shared/libStudicaLibDriver.dylib",
            "install_name_tool -change libtelemetry.dylib @rpath/libtelemetry.dylib osx/universal/shared/libStudicaLibDriver.dylib",
            "install_name_tool -change libtunables.dylib @rpath/libtunables.dylib osx/universal/shared/libStudicaLibDriver.dylib",
            "install_name_tool -change libwpiHal.dylib @rpath/libwpiHal.dylib osx/universal/shared/libStudicaLibDriver.dylib",
            "install_name_tool -change libwpimath.dylib @rpath/libwpimath.dylib osx/universal/shared/libStudicaLibDriver.dylib",
            "install_name_tool -change libwpinet.dylib @rpath/libwpinet.dylib osx/universal/shared/libStudicaLibDriver.dylib",
            "install_name_tool -change libwpiutil.dylib @rpath/libwpiutil.dylib osx/universal/shared/libStudicaLibDriver.dylib",
        ],
    )
    maybe(
        http_archive,
        "bazelrio_com_studica_frc_studicalib-driver_osxuniversalstatic",
        url = "https://dev.studica.com/maven/release/2027/com/studica/frc/StudicaLib-driver/2027.0.0-alpha-1/StudicaLib-driver-2027.0.0-alpha-1-osxuniversalstatic.zip",
        sha256 = "85722857c9a46b6f0c6c39abb70660e2ea819c4447eb17dfbde8bfddcec022df",
        build_file = "@bzlmodrio-studica//private/cpp/StudicaLib-driver:static.BUILD.bazel",
    )

    return mctx.extension_metadata(
        reproducible = True,
    )

deps = module_extension(
    __setup_bzlmodrio_studica_cpp_dependencies,
)

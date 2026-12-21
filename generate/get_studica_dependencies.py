import os

from bazelrio_gentool.deps.dependency_container import ModuleDependency
from bazelrio_gentool.load_vendordep_dependency import vendordep_dependency
from get_allwpilib_dependencies import get_allwpilib_dependencies


def get_studica_dependencies(
    use_local_allwpilib=False,
    use_local_opencv=False,
    use_local_ni=False,
    allwpilib_version_override="2027.0.0-alpha-8.bcr1",
    opencv_version_override="2027.4.13.0-4",
):
    SCRIPT_DIR = os.path.dirname(os.path.realpath(__file__))

    allwpilib_dependency = ModuleDependency(
        get_allwpilib_dependencies(
            use_local_opencv=use_local_opencv,
            use_local_ni=use_local_ni,
            opencv_version_override=opencv_version_override,
        ),
        use_local_version=use_local_allwpilib,
        local_rel_folder="../../libraries/bzlmodRio-allwpilib",
        remote_repo="bzlmodRio-allwpilib",
        override_version=allwpilib_version_override,
    )

    group = vendordep_dependency(
        "bzlmodrio-studica",
        os.path.join(SCRIPT_DIR, f"vendor_dep.json"),
        fail_on_hash_miss=False,
        has_static_libraries=True,
        install_name_lookup={
            "StudicaLib-driver": dict(
                artifact_install_name="StudicaLibDriver",
                deps=[
                    allwpilib_dependency.container.get_cc_dependency("hal-cpp"),
                    allwpilib_dependency.container.get_cc_dependency("wpimath-cpp"),
                    allwpilib_dependency.container.get_cc_dependency("wpinet-cpp"),
                ],
            ),
            "StudicaLib-cpp": dict(
                artifact_install_name="StudicaLib",
                deps=[
                    "StudicaLib-driver",
                    allwpilib_dependency.container.get_cc_dependency("wpilibc-cpp"),
                    allwpilib_dependency.container.get_cc_dependency("drivers-cpp"),
                    allwpilib_dependency.container.get_cc_dependency("fields-cpp"),
                ],
            ),
        },
    )
    group.add_module_dependency(allwpilib_dependency)

    group.add_cc_meta_dependency(
        "studicalib-driver",
        deps=[
            "StudicaLib-driver",
            "hal-cpp",
            "wpimath-cpp",
            "wpinet-cpp",
            "mrclib-cpp",
        ],
        platform_deps={},
        jni_deps={
            "//conditions:default": [
                "StudicaLib-driver",
                "mrclib-cpp",
            ]
        },
    )

    group.add_cc_meta_dependency(
        "studicalib-cpp",
        deps=[
            "StudicaLib-cpp",
            "StudicaLib-driver",
            "wpilibc-cpp",
            "drivers-cpp",
            "fields-cpp",
            "mrclib-cpp",
        ],
        platform_deps={},
    )

    group.add_java_meta_dependency(
        "studicalib-java",
        group_id=f"com_studica_frc",
        deps=[
            "wpilibj-java",
            "studicalib-driver",
        ],
    )

    return group

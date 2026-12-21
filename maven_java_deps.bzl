load("@bazel_tools//tools/build_defs/repo:jvm.bzl", "jvm_maven_import_external")

def __setup_bzlmodrio_studica_java_dependencies(mctx):
    jvm_maven_import_external(
        name = "com_studica_frc_studicalib_java",
        artifact = "com.studica.frc:StudicaLib-java:2027.0.0-alpha-1",
        artifact_sha256 = "5080e40400dc8e34892bfd114535970218865bfe1a0acfe54239d7f7b662665d",
        server_urls = ["https://dev.studica.com/maven/release/2027"],
    )

    return mctx.extension_metadata(
        reproducible = True,
    )

setup_bzlmodrio_studica_java_dependencies = module_extension(
    __setup_bzlmodrio_studica_java_dependencies,
)

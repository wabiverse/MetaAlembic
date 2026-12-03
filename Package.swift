// swift-tools-version: 5.10
import PackageDescription

// a library that exports nothing can not be a dll, so windows links it into whatever uses it
#if os(Windows)
  let libraryType: Product.Library.LibraryType? = nil
#else
  let libraryType: Product.Library.LibraryType? = .dynamic
#endif

let package = Package(
  name: "MetaAlembic",
  platforms: [
    .macOS(.v14),
    .visionOS(.v1),
    .iOS(.v17),
    .tvOS(.v17),
    .watchOS(.v10),
  ],
  products: [
    .library(
      name: "Alembic",
      type: libraryType,
      targets: ["Alembic"]
    ),
  ],
  dependencies: [
    .package(url: "https://github.com/wabiverse/MetaHDF5.git", from: "1.0.0"),
    .package(url: "https://github.com/wabiverse/MetaImath.git", from: "1.0.1"),
    .package(url: "https://github.com/wabiverse/MetaOpenEXR.git", from: "1.0.1"),
  ],
  targets: [
    .target(
      name: "Alembic",
      dependencies: [
        .product(name: "HDF5", package: "MetaHDF5"),
        .product(name: "Imath", package: "MetaImath"),
        .product(name: "OpenEXR", package: "MetaOpenEXR"),
      ],
      publicHeadersPath: "include",
      cxxSettings: [
        .headerSearchPath("include/Alembic/AbcMaterial"),
        .define("_ALLOW_COMPILER_AND_STL_VERSION_MISMATCH", .when(platforms: [.windows])),
        .define("_ALLOW_KEYWORD_MACROS", to: "1", .when(platforms: [.windows])),
        .define("static_assert(_conditional, ...)", to: "", .when(platforms: [.windows])),
      ]
    ),
  ],
  cLanguageStandard: .gnu17,
  cxxLanguageStandard: .cxx17
)

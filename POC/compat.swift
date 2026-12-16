// compat.swift — minimal Foundation shims for the x86sim no-Xcode toolchain.
//
// The hand-rolled Foundation overlay shipped with `x86sim dev setup` is built
// from a 21-file subset of swift-corelibs-foundation that omits
// `NSStringAPI.swift`, so two thin `String` conveniences are missing even
// though their underlying ObjC (`NSString`) counterparts import fine:
//
//   * String(format:_:)            (used by hexPreview)
//   * String.replacingOccurrences(of:with:)  (used by textPreview)
//
// Both are re-expressed here on top of the already-available NSString APIs, so
// the PoC compiles without rebuilding the whole Foundation overlay. Compile
// alongside main.swift:
//
//   x86sim tool nosdk swiftc -O -o mcm-class7-poc main.swift compat.swift
//
import Foundation

extension String {
    /// `String(format:_:)` — variadic C-printf style formatting via NSString.
    public init(format: String, _ args: CVarArg...) {
        self = withVaList(args) { NSString(format: format, arguments: $0) as String }
    }

    /// `replacingOccurrences(of:with:)` — bridges to NSString's implementation.
    public func replacingOccurrences(of: String, with: String) -> String {
        (self as NSString).replacingOccurrences(of: of, with: with) as String
    }
}

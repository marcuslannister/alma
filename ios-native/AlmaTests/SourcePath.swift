import Foundation

extension URL {
    /// A test file's `#filePath`, as a file in this tree. The compile cache
    /// compiles the tree's paths as "/^src/…" (Config/Debug.xcconfig), so that
    /// worktrees share it; the scheme tells the test where the tree is.
    init(sourcePath: String) {
        var path = sourcePath
        if path.hasPrefix("/^src/"), let src = ProcessInfo.processInfo.environment["ALMA_SOURCE_ROOT"] {
            path = src + path.dropFirst("/^src".count)
        }
        self.init(fileURLWithPath: path)
    }
}

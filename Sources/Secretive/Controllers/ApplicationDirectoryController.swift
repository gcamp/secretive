import Foundation

struct ApplicationDirectoryController {
}

extension ApplicationDirectoryController {

    var isInApplicationsDirectory: Bool {
        let bundlePath = Bundle.main.bundlePath
        for directory in applicationDirectories {
            if bundlePath.hasPrefix(directory) {
                return true
            }
        }
        if bundlePath.contains("/Library/Developer/Xcode") {
            return true
        }
        return false
    }

    private var applicationDirectories: [String] {
        let directories = NSSearchPathForDirectoriesInDomains(.allApplicationsDirectory, .allDomainsMask, true)
        // In the sandbox, the user domain resolves inside the app's container, so add the real ~/Applications too.
        guard let home = unsafe getpwuid(getuid())?.pointee.pw_dir else { return directories }
        return directories + [(unsafe String(cString: home) as NSString).appendingPathComponent("Applications")]
    }

}

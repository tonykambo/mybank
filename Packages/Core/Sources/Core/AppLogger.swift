import OSLog

public enum AppLogger {
    public static func started() {
        Logger(subsystem: "com.mybankco.mybank", category: "lifecycle")
            .notice("App started")
    }
}

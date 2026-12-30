import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnnouncementBannerConfiguration: Hashable, Sendable, JSON.Coded {
        @Named("hashId")
        public var hashId: String?
        @Named("isDismissible")
        public var isDismissible: Bool?
        @Named("isEnabled")
        public var isEnabled: Bool?
        public var message: String?
        public var visibility: Atlassian.Jira.AnnouncementBannerConfiguration.Visibility?

        public init(hashId: String? = nil, isDismissible: Bool? = nil, isEnabled: Bool? = nil, message: String? = nil, visibility: Atlassian.Jira.AnnouncementBannerConfiguration.Visibility? = nil) {
            self.hashId = hashId
            self.isDismissible = isDismissible
            self.isEnabled = isEnabled
            self.message = message
            self.visibility = visibility
        }
    }
}

extension Atlassian.Jira.AnnouncementBannerConfiguration.Visibility {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "public": .`public`
            case "private": .`private`
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .`public`: "public"
        case .`private`: "private"
        case .other(let value): value
        }
    }
}

extension Atlassian.Jira.AnnouncementBannerConfiguration {
    public enum Visibility: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `public`
        case `private`
        case other(String)
    }
}

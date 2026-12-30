public import Atlassian_Jira_Types
public import Atlassian_Jira_Types_1
import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension AtlassianJiraContracts1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct AnnouncementBanner: AnnouncementBanner.Interface, Sendable {
        public protocol Interface {
            func get() async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.AnnouncementBannerConfiguration
            func set(_ request: AtlassianJiraContracts1.AnnouncementBanner.Request.Set) async throws(Atlassian.Jira.Failure)
        }
    }
}

extension AtlassianJiraContracts1.AnnouncementBanner: HTTP.Interface {}

extension AtlassianJiraContracts1.AnnouncementBanner.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "rest/api/3/announcementBanner"
    }
}

extension AtlassianJiraContracts1.AnnouncementBanner.Set: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "rest/api/3/announcementBanner"
        HTTP.Body.json(AtlassianJiraContracts1.AnnouncementBanner.Request.Set.self)
    }
}

extension AtlassianJiraContracts1.AnnouncementBanner {
    public enum Request {}
}

extension AtlassianJiraContracts1.AnnouncementBanner.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Set: Hashable, Sendable, JSON.Coded {
        @Named("isDismissible")
        public var isDismissible: Bool?
        @Named("isEnabled")
        public var isEnabled: Bool?
        public var message: String?
        public var visibility: String?

        public init(isDismissible: Bool? = nil, isEnabled: Bool? = nil, message: String? = nil, visibility: String? = nil) {
            self.isDismissible = isDismissible
            self.isEnabled = isEnabled
            self.message = message
            self.visibility = visibility
        }
    }
}

public import Atlassian_Jira_Types
public import Atlassian_Jira_Types_1
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension AtlassianJiraContracts3.Mypreferences {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Locale: Locale.Interface, Sendable {
        public protocol Interface {
            func get() async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.Locale
            func set(_ request: AtlassianJiraContracts3.Mypreferences.Locale.Request.Set) async throws(Atlassian.Jira.Failure)
        }
    }
}

extension AtlassianJiraContracts3.Mypreferences.Locale: HTTP.Interface {}

extension AtlassianJiraContracts3.Mypreferences.Locale.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "rest/api/3/mypreferences/locale"
    }
}

extension AtlassianJiraContracts3.Mypreferences.Locale.Set: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "rest/api/3/mypreferences/locale"
        HTTP.Body.json(AtlassianJiraContracts3.Mypreferences.Locale.Request.Set.self)
    }
}

extension AtlassianJiraContracts3.Mypreferences.Locale {
    public enum Request {}
}

extension AtlassianJiraContracts3.Mypreferences.Locale.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Set: Hashable, Sendable, JSON.Coded {
        public var locale: String?

        public init(locale: String? = nil) {
            self.locale = locale
        }
    }
}

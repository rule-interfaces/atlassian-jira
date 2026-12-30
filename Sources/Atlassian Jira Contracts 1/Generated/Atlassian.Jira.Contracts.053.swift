public import Atlassian_Jira_Types
public import Atlassian_Jira_Types_1
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension AtlassianJiraContracts1.Configuration {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Timetracking: Timetracking.Interface, Sendable {
        public protocol Interface {
            var list: AtlassianJiraContracts1.Configuration.Timetracking.List { get }
            var options: AtlassianJiraContracts1.Configuration.Timetracking.Options { get }
            func get() async throws(Atlassian.Jira.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Atlassian.Jira.TimeTrackingProvider?>
            func set(_ request: AtlassianJiraContracts1.Configuration.Timetracking.Request.Set) async throws(Atlassian.Jira.Failure)
        }
    }
}

extension AtlassianJiraContracts1.Configuration.Timetracking: HTTP.Interface {}

extension AtlassianJiraContracts1.Configuration.Timetracking.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "rest/api/3/configuration/timetracking"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.Optional<HTTP.Reply.JSON<Atlassian.Jira.TimeTrackingProvider.Codec>>>, Atlassian.Jira.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.Optional(HTTP.Reply.JSON(Atlassian.Jira.TimeTrackingProvider.coder))), or: Atlassian.Jira.Failure.refusal)
    }
}

extension AtlassianJiraContracts1.Configuration.Timetracking.Set: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "rest/api/3/configuration/timetracking"
        HTTP.Body.json(AtlassianJiraContracts1.Configuration.Timetracking.Request.Set.self)
    }
}

extension AtlassianJiraContracts1.Configuration.Timetracking {
    public enum Request {}
}

extension AtlassianJiraContracts1.Configuration.Timetracking.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Set: Hashable, Sendable, JSON.Coded {
        public var key: String
        public var name: String?
        public var url: String?

        public init(key: String, name: String? = nil, url: String? = nil) {
            self.key = key
            self.name = name
            self.url = url
        }
    }
}

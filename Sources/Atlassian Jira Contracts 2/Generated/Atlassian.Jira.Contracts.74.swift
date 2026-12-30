public import Atlassian_Jira_Types
import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension AtlassianJiraContracts2.Issuetypescheme {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Issuetype: Issuetype.Interface, Sendable {
        public protocol Interface {
            var move: AtlassianJiraContracts2.Issuetypescheme.Issuetype.Move { get }
            func update(issueTypeSchemeId: Int64, _ request: AtlassianJiraContracts2.Issuetypescheme.Issuetype.Request.Update) async throws(Atlassian.Jira.Failure)
            func delete(issueTypeSchemeId: Int64, issueTypeId: Int64) async throws(Atlassian.Jira.Failure)
        }
    }
}

extension AtlassianJiraContracts2.Issuetypescheme.Issuetype: HTTP.Interface {}

extension AtlassianJiraContracts2.Issuetypescheme.Issuetype.Update: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "rest/api/3/issuetypescheme"
        \.issueTypeSchemeId
        "issuetype"
        HTTP.Body.json(AtlassianJiraContracts2.Issuetypescheme.Issuetype.Request.Update.self)
    }
}

extension AtlassianJiraContracts2.Issuetypescheme.Issuetype.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "rest/api/3/issuetypescheme"
        \.issueTypeSchemeId
        "issuetype"
        \.issueTypeId
    }
}

extension AtlassianJiraContracts2.Issuetypescheme.Issuetype {
    public enum Request {}
}

extension AtlassianJiraContracts2.Issuetypescheme.Issuetype.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("issueTypeIds")
        public var issueTypeIds: [String]

        public init(issueTypeIds: [String]) {
            self.issueTypeIds = issueTypeIds
        }
    }
}

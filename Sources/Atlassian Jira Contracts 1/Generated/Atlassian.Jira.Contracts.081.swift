public import Atlassian_Jira_Types
import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension AtlassianJiraContracts1.Field.Context {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Issuetype: Issuetype.Interface, Sendable {
        public protocol Interface {
            var remove: AtlassianJiraContracts1.Field.Context.Issuetype.Remove { get }
            func update(fieldId: String, contextId: Int64, _ request: AtlassianJiraContracts1.Field.Context.Issuetype.Request.Update) async throws(Atlassian.Jira.Failure)
        }
    }
}

extension AtlassianJiraContracts1.Field.Context.Issuetype: HTTP.Interface {}

extension AtlassianJiraContracts1.Field.Context.Issuetype.Update: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "rest/api/3/field"
        \.fieldId
        "context"
        \.contextId
        "issuetype"
        HTTP.Body.json(AtlassianJiraContracts1.Field.Context.Issuetype.Request.Update.self)
    }
}

extension AtlassianJiraContracts1.Field.Context.Issuetype {
    public enum Request {}
}

extension AtlassianJiraContracts1.Field.Context.Issuetype.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("isAnyIssueType")
        public var isAnyIssueType: Bool?
        @Named("issueTypeIds")
        public var issueTypeIds: [String?]?

        public init(isAnyIssueType: Bool? = nil, issueTypeIds: [String?]? = nil) {
            self.isAnyIssueType = isAnyIssueType
            self.issueTypeIds = issueTypeIds
        }
    }
}

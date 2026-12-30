public import Atlassian_Jira_Types
import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension AtlassianJiraContracts1.Field.Context.Issuetype {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Remove: Remove.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(fieldId: String, contextId: Int64, _ request: AtlassianJiraContracts1.Field.Context.Issuetype.Remove.RequestValues.CallAsFunction) async throws(Atlassian.Jira.Failure)
        }
    }
}

extension AtlassianJiraContracts1.Field.Context.Issuetype.Remove: HTTP.Interface {}

extension AtlassianJiraContracts1.Field.Context.Issuetype.Remove.Run: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "rest/api/3/field"
        \.fieldId
        "context"
        \.contextId
        "issuetype/remove"
        HTTP.Body.json(AtlassianJiraContracts1.Field.Context.Issuetype.Remove.RequestValues.CallAsFunction.self)
    }
}

extension AtlassianJiraContracts1.Field.Context.Issuetype.Remove {
    public enum RequestValues {}
}

extension AtlassianJiraContracts1.Field.Context.Issuetype.Remove.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        @Named("issueTypeIds")
        public var issueTypeIds: [String]

        public init(issueTypeIds: [String]) {
            self.issueTypeIds = issueTypeIds
        }
    }
}

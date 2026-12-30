public import Atlassian_Jira_Types
import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension AtlassianJiraContracts1.Field.Option.Suggestions {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Search: Search.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(
                fieldId: String,
                _ query: AtlassianJiraContracts1.Field.Option.Suggestions.Search.RequestValues.CallAsFunctionQuery
            ) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.IssueFieldOptionPage
        }
    }
}

extension AtlassianJiraContracts1.Field.Option.Suggestions.Search: HTTP.Interface {}

extension AtlassianJiraContracts1.Field.Option.Suggestions.Search.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "rest/api/3/field"
        \.fieldId
        "option/suggestions/search"
        HTTP.Query.form(AtlassianJiraContracts1.Field.Option.Suggestions.Search.RequestValues.CallAsFunctionQuery.self)
    }
}

extension AtlassianJiraContracts1.Field.Option.Suggestions.Search {
    public enum RequestValues {}
}

extension AtlassianJiraContracts1.Field.Option.Suggestions.Search.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct CallAsFunctionQuery: Hashable, Sendable, Form.Coded {
        @Named("startAt")
        public var startAt: Int64?
        @Named("maxResults")
        public var maxResults: Int32?
        @Named("projectId")
        public var projectId: Int64?

        public init(startAt: Int64? = nil, maxResults: Int32? = nil, projectId: Int64? = nil) {
            self.startAt = startAt
            self.maxResults = maxResults
            self.projectId = projectId
        }
    }
}

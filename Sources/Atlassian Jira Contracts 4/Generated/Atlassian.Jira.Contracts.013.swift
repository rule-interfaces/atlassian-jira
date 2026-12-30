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

extension AtlassianJiraContracts4.Statuses.Project {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct IssueTypeUsages: IssueTypeUsages.Interface, Sendable {
        public protocol Interface {
            func get(
                statusId: String,
                projectId: String,
                _ query: AtlassianJiraContracts4.Statuses.Project.IssueTypeUsages.Request.GetQuery
            ) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.StatusProjectIssueTypeUsageDTO
        }
    }
}

extension AtlassianJiraContracts4.Statuses.Project.IssueTypeUsages: HTTP.Interface {}

extension AtlassianJiraContracts4.Statuses.Project.IssueTypeUsages.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "rest/api/3/statuses"
        \.statusId
        "project"
        \.projectId
        "issueTypeUsages"
        HTTP.Query.form(AtlassianJiraContracts4.Statuses.Project.IssueTypeUsages.Request.GetQuery.self)
    }
}

extension AtlassianJiraContracts4.Statuses.Project.IssueTypeUsages {
    public enum Request {}
}

extension AtlassianJiraContracts4.Statuses.Project.IssueTypeUsages.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("nextPageToken")
        public var nextPageToken: String?
        @Named("maxResults")
        public var maxResults: Int32?

        public init(nextPageToken: String? = nil, maxResults: Int32? = nil) {
            self.nextPageToken = nextPageToken
            self.maxResults = maxResults
        }
    }
}

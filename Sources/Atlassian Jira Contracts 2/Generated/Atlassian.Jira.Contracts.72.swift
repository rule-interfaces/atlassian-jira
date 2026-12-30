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
public import JSON
public import JSON_Macros

extension AtlassianJiraContracts2.Issuetypescheme {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Project: Project.Interface, Sendable {
        public protocol Interface {
            func list(_ query: AtlassianJiraContracts2.Issuetypescheme.Project.Request.ListQuery) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.IssueTypeSchemeProjectsPage
            func set(_ request: AtlassianJiraContracts2.Issuetypescheme.Project.Request.Set) async throws(Atlassian.Jira.Failure)
        }
    }
}

extension AtlassianJiraContracts2.Issuetypescheme.Project: HTTP.Interface {}

extension AtlassianJiraContracts2.Issuetypescheme.Project.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "rest/api/3/issuetypescheme/project"
        HTTP.Query.form(AtlassianJiraContracts2.Issuetypescheme.Project.Request.ListQuery.self)
    }
}

extension AtlassianJiraContracts2.Issuetypescheme.Project.Set: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "rest/api/3/issuetypescheme/project"
        HTTP.Body.json(AtlassianJiraContracts2.Issuetypescheme.Project.Request.Set.self)
    }
}

extension AtlassianJiraContracts2.Issuetypescheme.Project {
    public enum Request {}
}

extension AtlassianJiraContracts2.Issuetypescheme.Project.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("projectId")
        public var projectId: [Int64]
        @Named("startAt")
        public var startAt: Int64?
        @Named("maxResults")
        public var maxResults: Int32?

        public init(projectId: [Int64], startAt: Int64? = nil, maxResults: Int32? = nil) {
            self.projectId = projectId
            self.startAt = startAt
            self.maxResults = maxResults
        }
    }
}

extension AtlassianJiraContracts2.Issuetypescheme.Project.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Set: Hashable, Sendable, JSON.Coded {
        @Named("issueTypeSchemeId")
        public var issueTypeSchemeId: String
        @Named("projectId")
        public var projectId: String

        public init(issueTypeSchemeId: String, projectId: String) {
            self.issueTypeSchemeId = issueTypeSchemeId
            self.projectId = projectId
        }
    }
}

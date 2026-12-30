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

extension AtlassianJiraContracts2.Issuetypescreenscheme {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Project: Project.Interface, Sendable {
        public protocol Interface {
            func list(_ query: AtlassianJiraContracts2.Issuetypescreenscheme.Project.Request.ListQuery) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.IssueTypeScreenSchemesProjectsPage
            func set(_ request: AtlassianJiraContracts2.Issuetypescreenscheme.Project.Request.Set) async throws(Atlassian.Jira.Failure)
            func list(
                issueTypeScreenSchemeId: String,
                _ query: AtlassianJiraContracts2.Issuetypescreenscheme.Project.Request.ListIssueTypeScreenSchemeIdQuery
            ) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.ProjectDetailsPage
        }
    }
}

extension AtlassianJiraContracts2.Issuetypescreenscheme.Project: HTTP.Interface {}

extension AtlassianJiraContracts2.Issuetypescreenscheme.Project.ListQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "rest/api/3/issuetypescreenscheme/project"
        HTTP.Query.form(AtlassianJiraContracts2.Issuetypescreenscheme.Project.Request.ListQuery.self)
    }
}

extension AtlassianJiraContracts2.Issuetypescreenscheme.Project.Set: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "rest/api/3/issuetypescreenscheme/project"
        HTTP.Body.json(AtlassianJiraContracts2.Issuetypescreenscheme.Project.Request.Set.self)
    }
}

extension AtlassianJiraContracts2.Issuetypescreenscheme.Project.ListIssueTypeScreenSchemeId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "rest/api/3/issuetypescreenscheme"
        \.issueTypeScreenSchemeId
        "project"
        HTTP.Query.form(AtlassianJiraContracts2.Issuetypescreenscheme.Project.Request.ListIssueTypeScreenSchemeIdQuery.self)
    }
}

extension AtlassianJiraContracts2.Issuetypescreenscheme.Project {
    public enum Request {}
}

extension AtlassianJiraContracts2.Issuetypescreenscheme.Project.Request {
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

extension AtlassianJiraContracts2.Issuetypescreenscheme.Project.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Set: Hashable, Sendable, JSON.Coded {
        @Named("issueTypeScreenSchemeId")
        public var issueTypeScreenSchemeId: String?
        @Named("projectId")
        public var projectId: String?

        public init(issueTypeScreenSchemeId: String? = nil, projectId: String? = nil) {
            self.issueTypeScreenSchemeId = issueTypeScreenSchemeId
            self.projectId = projectId
        }
    }
}

extension AtlassianJiraContracts2.Issuetypescreenscheme.Project.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListIssueTypeScreenSchemeIdQuery: Hashable, Sendable, Form.Coded {
        @Named("startAt")
        public var startAt: Int64?
        @Named("maxResults")
        public var maxResults: Int32?
        public var query: String?

        public init(startAt: Int64? = nil, maxResults: Int32? = nil, query: String? = nil) {
            self.startAt = startAt
            self.maxResults = maxResults
            self.query = query
        }
    }
}

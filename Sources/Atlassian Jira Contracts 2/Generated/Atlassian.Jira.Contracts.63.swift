public import Atlassian_Jira_Types
public import Atlassian_Jira_Types_1
import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension AtlassianJiraContracts2.Issuesecurityschemes {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Project: Project.Interface, Sendable {
        public protocol Interface {
            func list(_ query: AtlassianJiraContracts2.Issuesecurityschemes.Project.Request.ListQuery) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.IssueSecuritySchemeToProjectMappingPage
            func update(
                _ request: AtlassianJiraContracts2.Issuesecurityschemes.Project.Request.Update
            ) async throws(Atlassian.Jira.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Atlassian.Jira.TaskProgressOfAny?>
        }
    }
}

extension AtlassianJiraContracts2.Issuesecurityschemes.Project: HTTP.Interface {}

extension AtlassianJiraContracts2.Issuesecurityschemes.Project.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "rest/api/3/issuesecurityschemes/project"
        HTTP.Query.form(AtlassianJiraContracts2.Issuesecurityschemes.Project.Request.ListQuery.self)
    }
}

extension AtlassianJiraContracts2.Issuesecurityschemes.Project.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "rest/api/3/issuesecurityschemes/project"
        HTTP.Body.json(AtlassianJiraContracts2.Issuesecurityschemes.Project.Request.Update.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.Followed<HTTP.Reply.JSON<Atlassian.Jira.TaskProgressOfAny.Codec>>>, Atlassian.Jira.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.Followed(HTTP.Reply.JSON(Atlassian.Jira.TaskProgressOfAny.coder)), redirects: true), or: Atlassian.Jira.Failure.refusal)
    }
}

extension AtlassianJiraContracts2.Issuesecurityschemes.Project {
    public enum Request {}
}

extension AtlassianJiraContracts2.Issuesecurityschemes.Project.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("startAt")
        public var startAt: String?
        @Named("maxResults")
        public var maxResults: String?
        @Named("issueSecuritySchemeId")
        public var issueSecuritySchemeId: [String]?
        @Named("projectId")
        public var projectId: [String]?

        public init(startAt: String? = nil, maxResults: String? = nil, issueSecuritySchemeId: [String]? = nil, projectId: [String]? = nil) {
            self.startAt = startAt
            self.maxResults = maxResults
            self.issueSecuritySchemeId = issueSecuritySchemeId
            self.projectId = projectId
        }
    }
}

extension AtlassianJiraContracts2.Issuesecurityschemes.Project.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("projectId")
        public var projectId: String
        @Named("schemeId")
        public var schemeId: String
        @Named("oldToNewSecurityLevelMappings")
        public var oldToNewSecurityLevelMappings: [Atlassian.Jira.OldToNewSecurityLevelMappings]?

        public init(projectId: String, schemeId: String, oldToNewSecurityLevelMappings: [Atlassian.Jira.OldToNewSecurityLevelMappings]? = nil) {
            self.projectId = projectId
            self.schemeId = schemeId
            self.oldToNewSecurityLevelMappings = oldToNewSecurityLevelMappings
        }
    }
}

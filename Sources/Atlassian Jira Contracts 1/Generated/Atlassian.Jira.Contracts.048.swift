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
import JSON

extension AtlassianJiraContracts1.Config.Fieldschemes {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Projects: Projects.Interface, Sendable {
        public protocol Interface {
            func list(_ query: AtlassianJiraContracts1.Config.Fieldschemes.Projects.Request.ListQuery) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.GetProjectsWithFieldSchemesResponsePage
            func update(
                _ request: [String: Atlassian.Jira.FieldSchemeToProjectsRequest]
            ) async throws(Atlassian.Jira.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Atlassian.Jira.FieldSchemeToProjectsResponse?>
            func list(
                id: Int64,
                _ query: AtlassianJiraContracts1.Config.Fieldschemes.Projects.Request.ListIdQuery
            ) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.FieldAssociationSchemeProjectSearchResultPage
        }
    }
}

extension AtlassianJiraContracts1.Config.Fieldschemes.Projects: HTTP.Interface {}

extension AtlassianJiraContracts1.Config.Fieldschemes.Projects.ListQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "rest/api/3/config/fieldschemes/projects"
        HTTP.Query.form(AtlassianJiraContracts1.Config.Fieldschemes.Projects.Request.ListQuery.self)
    }
}

extension AtlassianJiraContracts1.Config.Fieldschemes.Projects.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "rest/api/3/config/fieldschemes/projects"
        HTTP.Body.json([String: Atlassian.Jira.FieldSchemeToProjectsRequest].self)
    }

    public static var reply:
        HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.Optional<HTTP.Reply.JSON<Atlassian.Jira.FieldSchemeToProjectsResponse.Codec>>>, Atlassian.Jira.Failure.Refusal>
    {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.Optional(HTTP.Reply.JSON(Atlassian.Jira.FieldSchemeToProjectsResponse.coder))), or: Atlassian.Jira.Failure.refusal)
    }
}

extension AtlassianJiraContracts1.Config.Fieldschemes.Projects.ListId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "rest/api/3/config/fieldschemes"
        \.id
        "projects"
        HTTP.Query.form(AtlassianJiraContracts1.Config.Fieldschemes.Projects.Request.ListIdQuery.self)
    }
}

extension AtlassianJiraContracts1.Config.Fieldschemes.Projects {
    public enum Request {}
}

extension AtlassianJiraContracts1.Config.Fieldschemes.Projects.Request {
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

extension AtlassianJiraContracts1.Config.Fieldschemes.Projects.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListIdQuery: Hashable, Sendable, Form.Coded {
        @Named("startAt")
        public var startAt: Int64?
        @Named("maxResults")
        public var maxResults: Int32?
        @Named("projectId")
        public var projectId: [Int64]?
        public var query: String?

        public init(startAt: Int64? = nil, maxResults: Int32? = nil, projectId: [Int64]? = nil, query: String? = nil) {
            self.startAt = startAt
            self.maxResults = maxResults
            self.projectId = projectId
            self.query = query
        }
    }
}

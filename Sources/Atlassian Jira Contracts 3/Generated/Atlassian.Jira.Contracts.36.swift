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

extension AtlassianJiraContracts3 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Priorityscheme: Priorityscheme.Interface, Sendable {
        public protocol Interface {
            var mappings: AtlassianJiraContracts3.Priorityscheme.Mappings { get }
            var priorities: AtlassianJiraContracts3.Priorityscheme.Priorities { get }
            var projects: AtlassianJiraContracts3.Priorityscheme.Projects { get }
            func list(_ query: AtlassianJiraContracts3.Priorityscheme.Request.ListQuery) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.PrioritySchemeWithPaginatedPrioritiesAndProjectsPage
            func create(
                _ request: AtlassianJiraContracts3.Priorityscheme.Request.Create
            ) async throws(Atlassian.Jira.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Atlassian.Jira.PrioritySchemeId>
            func update(schemeId: String, _ request: AtlassianJiraContracts3.Priorityscheme.Request.Update) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.UpdatePrioritySchemeResponse
            func delete(schemeId: String) async throws(Atlassian.Jira.Failure)
        }
    }
}

extension AtlassianJiraContracts3.Priorityscheme: HTTP.Interface {}

extension AtlassianJiraContracts3.Priorityscheme.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "rest/api/3/priorityscheme"
        HTTP.Query.form(AtlassianJiraContracts3.Priorityscheme.Request.ListQuery.self)
    }
}

extension AtlassianJiraContracts3.Priorityscheme.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "rest/api/3/priorityscheme"
        HTTP.Body.json(AtlassianJiraContracts3.Priorityscheme.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.JSON<Atlassian.Jira.PrioritySchemeId.Codec>>, Atlassian.Jira.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.JSON(Atlassian.Jira.PrioritySchemeId.coder)), or: Atlassian.Jira.Failure.refusal)
    }
}

extension AtlassianJiraContracts3.Priorityscheme.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "rest/api/3/priorityscheme"
        \.schemeId
        HTTP.Body.json(AtlassianJiraContracts3.Priorityscheme.Request.Update.self)
    }
}

extension AtlassianJiraContracts3.Priorityscheme.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "rest/api/3/priorityscheme"
        \.schemeId
    }
}

extension AtlassianJiraContracts3.Priorityscheme {
    public enum Request {}
}

extension AtlassianJiraContracts3.Priorityscheme.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("startAt")
        public var startAt: String?
        @Named("maxResults")
        public var maxResults: String?
        @Named("priorityId")
        public var priorityId: [Int64]?
        @Named("schemeId")
        public var schemeId: [Int64]?
        @Named("schemeName")
        public var schemeName: String?
        @Named("onlyDefault")
        public var onlyDefault: Bool?
        @Named("orderBy")
        public var orderBy: String?
        public var expand: String?

        public init(
            startAt: String? = nil,
            maxResults: String? = nil,
            priorityId: [Int64]? = nil,
            schemeId: [Int64]? = nil,
            schemeName: String? = nil,
            onlyDefault: Bool? = nil,
            orderBy: String? = nil,
            expand: String? = nil
        ) {
            self.startAt = startAt
            self.maxResults = maxResults
            self.priorityId = priorityId
            self.schemeId = schemeId
            self.schemeName = schemeName
            self.onlyDefault = onlyDefault
            self.orderBy = orderBy
            self.expand = expand
        }
    }
}

extension AtlassianJiraContracts3.Priorityscheme.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("defaultPriorityId")
        public var defaultPriorityId: Int64
        public var name: String
        @Named("priorityIds")
        public var priorityIds: [Int64]
        public var description: String?
        public var mappings: Atlassian.Jira.PriorityMapping?
        @Named("projectIds")
        public var projectIds: [Int64]?

        public init(defaultPriorityId: Int64, name: String, priorityIds: [Int64], description: String? = nil, mappings: Atlassian.Jira.PriorityMapping? = nil, projectIds: [Int64]? = nil) {
            self.defaultPriorityId = defaultPriorityId
            self.name = name
            self.priorityIds = priorityIds
            self.description = description
            self.mappings = mappings
            self.projectIds = projectIds
        }
    }
}

extension AtlassianJiraContracts3.Priorityscheme.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("defaultPriorityId")
        public var defaultPriorityId: Int64?
        public var description: String?
        public var mappings: Atlassian.Jira.PriorityMapping?
        public var name: String?
        public var priorities: Atlassian.Jira.UpdatePrioritiesInSchemeRequest?
        public var projects: Atlassian.Jira.UpdateProjectsInSchemeRequest?

        public init(
            defaultPriorityId: Int64? = nil,
            description: String? = nil,
            mappings: Atlassian.Jira.PriorityMapping? = nil,
            name: String? = nil,
            priorities: Atlassian.Jira.UpdatePrioritiesInSchemeRequest? = nil,
            projects: Atlassian.Jira.UpdateProjectsInSchemeRequest? = nil
        ) {
            self.defaultPriorityId = defaultPriorityId
            self.description = description
            self.mappings = mappings
            self.name = name
            self.priorities = priorities
            self.projects = projects
        }
    }
}

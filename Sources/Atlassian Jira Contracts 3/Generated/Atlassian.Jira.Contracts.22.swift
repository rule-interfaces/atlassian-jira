public import Atlassian_Jira_Types
public import Atlassian_Jira_Types_1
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

extension AtlassianJiraContracts3.Plans {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Plan: Plan.Interface, Sendable {
        public protocol Interface {
            var archive: AtlassianJiraContracts3.Plans.Plan.Archive { get }
            var team: AtlassianJiraContracts3.Plans.Plan.Team { get }
            var trash: AtlassianJiraContracts3.Plans.Plan.Trash { get }
            func list(_ query: AtlassianJiraContracts3.Plans.Plan.Request.ListQuery) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.PlanCursorPage
            func create(_ query: AtlassianJiraContracts3.Plans.Plan.Request.CreateQuery, _ request: AtlassianJiraContracts3.Plans.Plan.Request.Create) async throws(Atlassian.Jira.Failure) -> Int64
            func get(planId: Int64, _ query: AtlassianJiraContracts3.Plans.Plan.Request.GetQuery) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.GetPlanResponse
            func update(planId: Int64, _ query: AtlassianJiraContracts3.Plans.Plan.Request.UpdateQuery, _ request: [Atlassian.Jira.PatchOperation]) async throws(Atlassian.Jira.Failure)
            func duplicate(planId: Int64, _ request: AtlassianJiraContracts3.Plans.Plan.Request.Duplicate) async throws(Atlassian.Jira.Failure) -> Int64
        }
    }
}

extension AtlassianJiraContracts3.Plans.Plan: HTTP.Interface {}

extension AtlassianJiraContracts3.Plans.Plan.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "rest/api/3/plans/plan"
        HTTP.Query.form(AtlassianJiraContracts3.Plans.Plan.Request.ListQuery.self)
    }
}

extension AtlassianJiraContracts3.Plans.Plan.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "rest/api/3/plans/plan"
        HTTP.Query.form(AtlassianJiraContracts3.Plans.Plan.Request.CreateQuery.self)
        HTTP.Body.json(AtlassianJiraContracts3.Plans.Plan.Request.Create.self)
    }
}

extension AtlassianJiraContracts3.Plans.Plan.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "rest/api/3/plans/plan"
        \.planId
        HTTP.Query.form(AtlassianJiraContracts3.Plans.Plan.Request.GetQuery.self)
    }
}

extension AtlassianJiraContracts3.Plans.Plan.Update: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "rest/api/3/plans/plan"
        \.planId
        HTTP.Query.form(AtlassianJiraContracts3.Plans.Plan.Request.UpdateQuery.self)
        HTTP.Body.json([Atlassian.Jira.PatchOperation].self, type: "application", subtype: "json-patch+json")
    }
}

extension AtlassianJiraContracts3.Plans.Plan.Duplicate: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "rest/api/3/plans/plan"
        \.planId
        "duplicate"
        HTTP.Body.json(AtlassianJiraContracts3.Plans.Plan.Request.Duplicate.self)
    }
}

extension AtlassianJiraContracts3.Plans.Plan {
    public enum Request {}
}

extension AtlassianJiraContracts3.Plans.Plan.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("includeTrashed")
        public var includeTrashed: Bool?
        @Named("includeArchived")
        public var includeArchived: Bool?
        public var cursor: String?
        @Named("maxResults")
        public var maxResults: Int32?

        public init(includeTrashed: Bool? = nil, includeArchived: Bool? = nil, cursor: String? = nil, maxResults: Int32? = nil) {
            self.includeTrashed = includeTrashed
            self.includeArchived = includeArchived
            self.cursor = cursor
            self.maxResults = maxResults
        }
    }
}

extension AtlassianJiraContracts3.Plans.Plan.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        @Named("useGroupId")
        public var useGroupId: Bool?

        public init(useGroupId: Bool? = nil) {
            self.useGroupId = useGroupId
        }
    }
}

extension AtlassianJiraContracts3.Plans.Plan.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("issueSources")
        public var issueSources: [Atlassian.Jira.CreateIssueSourceRequest]
        public var name: String
        public var scheduling: Atlassian.Jira.CreateSchedulingRequest
        @Named("crossProjectReleases")
        public var crossProjectReleases: [Atlassian.Jira.CreateCrossProjectReleaseRequest]?
        @Named("customFields")
        public var customFields: [Atlassian.Jira.CreateCustomFieldRequest]?
        @Named("exclusionRules")
        public var exclusionRules: Atlassian.Jira.CreateExclusionRulesRequest?
        @Named("leadAccountId")
        public var leadAccountId: String?
        public var permissions: [Atlassian.Jira.CreatePermissionRequest]?

        public init(
            issueSources: [Atlassian.Jira.CreateIssueSourceRequest],
            name: String,
            scheduling: Atlassian.Jira.CreateSchedulingRequest,
            crossProjectReleases: [Atlassian.Jira.CreateCrossProjectReleaseRequest]? = nil,
            customFields: [Atlassian.Jira.CreateCustomFieldRequest]? = nil,
            exclusionRules: Atlassian.Jira.CreateExclusionRulesRequest? = nil,
            leadAccountId: String? = nil,
            permissions: [Atlassian.Jira.CreatePermissionRequest]? = nil
        ) {
            self.issueSources = issueSources
            self.name = name
            self.scheduling = scheduling
            self.crossProjectReleases = crossProjectReleases
            self.customFields = customFields
            self.exclusionRules = exclusionRules
            self.leadAccountId = leadAccountId
            self.permissions = permissions
        }
    }
}

extension AtlassianJiraContracts3.Plans.Plan.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("useGroupId")
        public var useGroupId: Bool?

        public init(useGroupId: Bool? = nil) {
            self.useGroupId = useGroupId
        }
    }
}

extension AtlassianJiraContracts3.Plans.Plan.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UpdateQuery: Hashable, Sendable, Form.Coded {
        @Named("useGroupId")
        public var useGroupId: Bool?

        public init(useGroupId: Bool? = nil) {
            self.useGroupId = useGroupId
        }
    }
}

extension AtlassianJiraContracts3.Plans.Plan.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Duplicate: Hashable, Sendable, JSON.Coded {
        public var name: String

        public init(name: String) {
            self.name = name
        }
    }
}

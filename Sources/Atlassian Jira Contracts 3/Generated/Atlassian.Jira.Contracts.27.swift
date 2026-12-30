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

extension AtlassianJiraContracts3 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Policies: Policies.Interface, Sendable {
        public protocol Interface {
            var project: AtlassianJiraContracts3.Policies.Project { get }
            func list(_ query: AtlassianJiraContracts3.Policies.Request.ListQuery) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.PolicySummaryResponse
            func apply(policyId: String, _ request: AtlassianJiraContracts3.Policies.Request.Apply) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.BulkPolicyOperationResponse
            func remove(policyId: String, _ request: AtlassianJiraContracts3.Policies.Request.Remove) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.BulkPolicyOperationResponse
        }
    }
}

extension AtlassianJiraContracts3.Policies: HTTP.Interface {}

extension AtlassianJiraContracts3.Policies.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "rest/api/3/policies"
        HTTP.Query.form(AtlassianJiraContracts3.Policies.Request.ListQuery.self)
    }
}

extension AtlassianJiraContracts3.Policies.Apply: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "rest/api/3/policies"
        \.policyId
        "apply"
        HTTP.Body.json(AtlassianJiraContracts3.Policies.Request.Apply.self)
    }
}

extension AtlassianJiraContracts3.Policies.Remove: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "rest/api/3/policies"
        \.policyId
        "remove"
        HTTP.Body.json(AtlassianJiraContracts3.Policies.Request.Remove.self)
    }
}

extension AtlassianJiraContracts3.Policies {
    public enum Request {}
}

extension AtlassianJiraContracts3.Policies.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("startAt")
        public var startAt: Int64?
        @Named("maxResults")
        public var maxResults: Int32?
        public var cursor: String?

        public init(startAt: Int64? = nil, maxResults: Int32? = nil, cursor: String? = nil) {
            self.startAt = startAt
            self.maxResults = maxResults
            self.cursor = cursor
        }
    }
}

extension AtlassianJiraContracts3.Policies.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Apply: Hashable, Sendable, JSON.Coded {
        @Named("projectIds")
        public var projectIds: [Int64]?

        public init(projectIds: [Int64]? = nil) {
            self.projectIds = projectIds
        }
    }
}

extension AtlassianJiraContracts3.Policies.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Remove: Hashable, Sendable, JSON.Coded {
        @Named("projectIds")
        public var projectIds: [Int64]?

        public init(projectIds: [Int64]? = nil) {
            self.projectIds = projectIds
        }
    }
}

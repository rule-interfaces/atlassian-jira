public import Atlassian_Jira_Types
import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension AtlassianJiraContracts3.Policies {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Project: Project.Interface, Sendable {
        public protocol Interface {
            var policies: AtlassianJiraContracts3.Policies.Project.Policies { get }
            var rules: AtlassianJiraContracts3.Policies.Project.Rules { get }
            func list(projectIdOrKey: String) async throws(Atlassian.Jira.Failure) -> [Atlassian.Jira.StatePolicyDocument]
            func validate(projectIdOrKey: String, _ request: AtlassianJiraContracts3.Policies.Project.Request.Validate) async throws(Atlassian.Jira.Failure)
        }
    }
}

extension AtlassianJiraContracts3.Policies.Project: HTTP.Interface {}

extension AtlassianJiraContracts3.Policies.Project.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "rest/api/3/policies/project"
        \.projectIdOrKey
    }
}

extension AtlassianJiraContracts3.Policies.Project.Validate: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "rest/api/3/policies/project"
        \.projectIdOrKey
        "validate"
        HTTP.Body.json(AtlassianJiraContracts3.Policies.Project.Request.Validate.self)
    }
}

extension AtlassianJiraContracts3.Policies.Project {
    public enum Request {}
}

extension AtlassianJiraContracts3.Policies.Project.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Validate: Hashable, Sendable, JSON.Coded {
        @Named("policyIds")
        public var policyIds: [String]?

        public init(policyIds: [String]? = nil) {
            self.policyIds = policyIds
        }
    }
}

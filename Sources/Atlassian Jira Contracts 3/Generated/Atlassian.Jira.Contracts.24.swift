public import Atlassian_Jira_Types
import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension AtlassianJiraContracts3.Policies.Project {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Policies: Policies.Interface, Sendable {
        public protocol Interface {
            func set(projectIdOrKey: String, _ request: AtlassianJiraContracts3.Policies.Project.Policies.Request.Set) async throws(Atlassian.Jira.Failure)
        }
    }
}

extension AtlassianJiraContracts3.Policies.Project.Policies: HTTP.Interface {}

extension AtlassianJiraContracts3.Policies.Project.Policies.Set: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "rest/api/3/policies/project"
        \.projectIdOrKey
        "policies"
        HTTP.Body.json(AtlassianJiraContracts3.Policies.Project.Policies.Request.Set.self)
    }
}

extension AtlassianJiraContracts3.Policies.Project.Policies {
    public enum Request {}
}

extension AtlassianJiraContracts3.Policies.Project.Policies.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Set: Hashable, Sendable, JSON.Coded {
        @Named("policyIds")
        public var policyIds: [String]?

        public init(policyIds: [String]? = nil) {
            self.policyIds = policyIds
        }
    }
}

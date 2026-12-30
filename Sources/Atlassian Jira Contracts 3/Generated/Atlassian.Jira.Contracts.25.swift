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

extension AtlassianJiraContracts3.Policies.Project {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Rules: Rules.Interface, Sendable {
        public protocol Interface {
            func list(projectIdOrKey: String, _ query: AtlassianJiraContracts3.Policies.Project.Rules.Request.ListQuery) async throws(Atlassian.Jira.Failure) -> [Atlassian.Jira.StatePolicyRule]
        }
    }
}

extension AtlassianJiraContracts3.Policies.Project.Rules: HTTP.Interface {}

extension AtlassianJiraContracts3.Policies.Project.Rules.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "rest/api/3/policies/project"
        \.projectIdOrKey
        "rules"
        HTTP.Query.form(AtlassianJiraContracts3.Policies.Project.Rules.Request.ListQuery.self)
    }
}

extension AtlassianJiraContracts3.Policies.Project.Rules {
    public enum Request {}
}

extension AtlassianJiraContracts3.Policies.Project.Rules.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("ruleTypeIds")
        public var ruleTypeIds: [String]?

        public init(ruleTypeIds: [String]? = nil) {
            self.ruleTypeIds = ruleTypeIds
        }
    }
}

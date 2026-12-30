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

extension AtlassianJiraContracts4.Workflow.Rule {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Config: Config.Interface, Sendable {
        public protocol Interface {
            var delete: AtlassianJiraContracts4.Workflow.Rule.Config.Delete { get }
            func list(_ query: AtlassianJiraContracts4.Workflow.Rule.Config.Request.ListQuery) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.WorkflowTransitionRulesPage
            func update(_ request: AtlassianJiraContracts4.Workflow.Rule.Config.Request.Update) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.WorkflowTransitionRulesUpdateErrors
        }
    }
}

extension AtlassianJiraContracts4.Workflow.Rule.Config: HTTP.Interface {}

extension AtlassianJiraContracts4.Workflow.Rule.Config.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "rest/api/3/workflow/rule/config"
        HTTP.Query.form(AtlassianJiraContracts4.Workflow.Rule.Config.Request.ListQuery.self)
    }
}

extension AtlassianJiraContracts4.Workflow.Rule.Config.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "rest/api/3/workflow/rule/config"
        HTTP.Body.json(AtlassianJiraContracts4.Workflow.Rule.Config.Request.Update.self)
    }
}

extension AtlassianJiraContracts4.Workflow.Rule.Config {
    public enum Request {}
}

extension AtlassianJiraContracts4.Workflow.Rule.Config.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var types: [AtlassianJiraContracts4.Workflow.Rule.Config.Request.ListQuery.Types]
        @Named("startAt")
        public var startAt: Int64?
        @Named("maxResults")
        public var maxResults: Int32?
        public var keys: [String]?
        @Named("workflowNames")
        public var workflowNames: [String]?
        @Named("withTags")
        public var withTags: [String]?
        public var expand: String?

        public init(
            types: [AtlassianJiraContracts4.Workflow.Rule.Config.Request.ListQuery.Types],
            startAt: Int64? = nil,
            maxResults: Int32? = nil,
            keys: [String]? = nil,
            workflowNames: [String]? = nil,
            withTags: [String]? = nil,
            expand: String? = nil
        ) {
            self.types = types
            self.startAt = startAt
            self.maxResults = maxResults
            self.keys = keys
            self.workflowNames = workflowNames
            self.withTags = withTags
            self.expand = expand
        }
    }
}

extension AtlassianJiraContracts4.Workflow.Rule.Config.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var workflows: [Atlassian.Jira.WorkflowTransitionRules]

        public init(workflows: [Atlassian.Jira.WorkflowTransitionRules]) {
            self.workflows = workflows
        }
    }
}

extension AtlassianJiraContracts4.Workflow.Rule.Config.Request.ListQuery.Types {
    public var description: String { rawValue }
}

extension AtlassianJiraContracts4.Workflow.Rule.Config.Request.ListQuery {
    public enum Types: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case postfunction
        case condition
        case validator
    }
}

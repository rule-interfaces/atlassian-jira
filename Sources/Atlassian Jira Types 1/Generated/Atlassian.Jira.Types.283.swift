public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppWorkflowTransitionRule: Hashable, Sendable, JSON.Coded {
        public var configuration: Atlassian.Jira.RuleConfiguration
        public var id: String
        public var key: String?
        public var transition: Atlassian.Jira.WorkflowTransition?

        public init(configuration: Atlassian.Jira.RuleConfiguration, id: String, key: String? = nil, transition: Atlassian.Jira.WorkflowTransition? = nil) {
            self.configuration = configuration
            self.id = id
            self.key = key
            self.transition = transition
        }
    }
}

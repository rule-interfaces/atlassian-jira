import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AvailableWorkflowTriggers: Hashable, Sendable, JSON.Coded {
        @Named("availableTypes")
        public var availableTypes: [Atlassian.Jira.AvailableWorkflowTriggerTypes]
        @Named("ruleKey")
        public var ruleKey: String

        public init(availableTypes: [Atlassian.Jira.AvailableWorkflowTriggerTypes], ruleKey: String) {
            self.availableTypes = availableTypes
            self.ruleKey = ruleKey
        }
    }
}

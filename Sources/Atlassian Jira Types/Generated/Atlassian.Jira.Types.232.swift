public import Atlassian_Jira_Types_1
import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContextDefaultValues: Hashable, Sendable, JSON.Coded {
        @Named("contextId")
        public var contextId: Int64
        @Named("defaultValues")
        public var defaultValues: [Atlassian.Jira.IssueTypeDefaultValue]?

        public init(contextId: Int64, defaultValues: [Atlassian.Jira.IssueTypeDefaultValue]? = nil) {
            self.contextId = contextId
            self.defaultValues = defaultValues
        }
    }
}

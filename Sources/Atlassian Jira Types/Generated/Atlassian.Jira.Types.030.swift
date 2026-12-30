public import Atlassian_Jira_Types_1
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct JiraExpressionResult: Hashable, Sendable, JSON.Coded {
        public var value: JSON
        public var meta: Atlassian.Jira.JiraExpressionEvaluationMetaData?

        public init(value: JSON, meta: Atlassian.Jira.JiraExpressionEvaluationMetaData? = nil) {
            self.value = value
            self.meta = meta
        }
    }
}

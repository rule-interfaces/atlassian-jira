public import Atlassian_Jira_Types_1
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct JExpEvaluateJiraExpressionResult: Hashable, Sendable, JSON.Coded {
        public var value: JSON
        public var meta: Atlassian.Jira.JExpEvaluateMetaData?

        public init(value: JSON, meta: Atlassian.Jira.JExpEvaluateMetaData? = nil) {
            self.value = value
            self.meta = meta
        }
    }
}

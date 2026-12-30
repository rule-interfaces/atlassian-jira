import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct JiraSelectedOptionField: Hashable, Sendable, JSON.Coded {
        @Named("optionId")
        public var optionId: Int64?

        public init(optionId: Int64? = nil) {
            self.optionId = optionId
        }
    }
}

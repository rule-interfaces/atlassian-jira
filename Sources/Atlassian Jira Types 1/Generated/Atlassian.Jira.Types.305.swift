import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct JiraDateTimeInput: Hashable, Sendable, JSON.Coded {
        @Named("formattedDateTime")
        public var formattedDateTime: String

        public init(formattedDateTime: String) {
            self.formattedDateTime = formattedDateTime
        }
    }
}

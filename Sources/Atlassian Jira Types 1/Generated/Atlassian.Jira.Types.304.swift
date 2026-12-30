import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct JiraColorInput: Hashable, Sendable, JSON.Coded {
        public var name: String

        public init(name: String) {
            self.name = name
        }
    }
}

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct JiraDateInput: Hashable, Sendable, JSON.Coded {
        @Named("formattedDate")
        public var formattedDate: String

        public init(formattedDate: String) {
            self.formattedDate = formattedDate
        }
    }
}

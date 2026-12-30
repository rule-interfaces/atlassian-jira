import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomFieldContext: Hashable, Sendable, JSON.Coded {
        public var description: String
        public var id: String
        @Named("isAnyIssueType")
        public var isAnyIssueType: Bool
        @Named("isGlobalContext")
        public var isGlobalContext: Bool
        public var name: String

        public init(description: String, id: String, isAnyIssueType: Bool, isGlobalContext: Bool, name: String) {
            self.description = description
            self.id = id
            self.isAnyIssueType = isAnyIssueType
            self.isGlobalContext = isGlobalContext
            self.name = name
        }
    }
}

import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssueError: Hashable, Sendable, JSON.Coded {
        @Named("errorMessage")
        public var errorMessage: String?
        public var id: String?

        public init(errorMessage: String? = nil, id: String? = nil) {
            self.errorMessage = errorMessage
            self.id = id
        }
    }
}

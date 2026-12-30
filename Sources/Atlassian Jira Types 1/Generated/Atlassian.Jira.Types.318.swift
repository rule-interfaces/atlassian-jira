import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProjectDataPolicy: Hashable, Sendable, JSON.Coded {
        @Named("anyContentBlocked")
        public var anyContentBlocked: Bool?

        public init(anyContentBlocked: Bool? = nil) {
            self.anyContentBlocked = anyContentBlocked
        }
    }
}

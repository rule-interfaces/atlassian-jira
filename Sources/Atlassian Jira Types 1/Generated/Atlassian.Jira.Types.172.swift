import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BulkEditActionError: Hashable, Sendable, JSON.Coded {
        @Named("errorMessages")
        public var errorMessages: [String]
        public var errors: [String: String]

        public init(errorMessages: [String], errors: [String: String]) {
            self.errorMessages = errorMessages
            self.errors = errors
        }
    }
}

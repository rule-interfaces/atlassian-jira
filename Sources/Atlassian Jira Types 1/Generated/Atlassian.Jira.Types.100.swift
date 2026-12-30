import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ErrorCollection: Hashable, Sendable, JSON.Coded {
        @Named("errorMessages")
        public var errorMessages: [String]?
        public var errors: [String: String]?
        public var status: Int32?

        public init(errorMessages: [String]? = nil, errors: [String: String]? = nil, status: Int32? = nil) {
            self.errorMessages = errorMessages
            self.errors = errors
            self.status = status
        }
    }
}

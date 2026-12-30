import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BulkOperationErrorResult: Hashable, Sendable, JSON.Coded {
        @Named("elementErrors")
        public var elementErrors: Atlassian.Jira.ErrorCollection?
        @Named("failedElementNumber")
        public var failedElementNumber: Int32?
        public var status: Int32?

        public init(elementErrors: Atlassian.Jira.ErrorCollection? = nil, failedElementNumber: Int32? = nil, status: Int32? = nil) {
            self.elementErrors = elementErrors
            self.failedElementNumber = failedElementNumber
            self.status = status
        }
    }
}

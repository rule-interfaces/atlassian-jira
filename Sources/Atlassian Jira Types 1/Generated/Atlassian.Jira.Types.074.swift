import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct JqlFunctionPrecomputationUpdate: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var error: String?
        public var value: String?

        public init(id: String, error: String? = nil, value: String? = nil) {
            self.id = id
            self.error = error
            self.value = value
        }
    }
}

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct JqlFunctionPrecomputationUpdateResponse: Hashable, Sendable, JSON.Coded {
        @Named("notFoundPrecomputationIDs")
        public var notFoundPrecomputationIds: [String]?

        public init(notFoundPrecomputationIds: [String]? = nil) {
            self.notFoundPrecomputationIds = notFoundPrecomputationIds
        }
    }
}

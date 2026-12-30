public import Atlassian_Jira_Types_1
import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct JqlFunctionPrecomputationGetByIdResponse: Hashable, Sendable, JSON.Coded {
        @Named("notFoundPrecomputationIDs")
        public var notFoundPrecomputationIds: [String]?
        public var precomputations: [Atlassian.Jira.JqlFunctionPrecomputation]?

        public init(notFoundPrecomputationIds: [String]? = nil, precomputations: [Atlassian.Jira.JqlFunctionPrecomputation]? = nil) {
            self.notFoundPrecomputationIds = notFoundPrecomputationIds
            self.precomputations = precomputations
        }
    }
}

import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StatusesPerWorkflow: Hashable, Sendable, JSON.Coded {
        @Named("initialStatusId")
        public var initialStatusId: String?
        public var statuses: [String]?
        @Named("workflowId")
        public var workflowId: String?

        public init(initialStatusId: String? = nil, statuses: [String]? = nil, workflowId: String? = nil) {
            self.initialStatusId = initialStatusId
            self.statuses = statuses
            self.workflowId = workflowId
        }
    }
}

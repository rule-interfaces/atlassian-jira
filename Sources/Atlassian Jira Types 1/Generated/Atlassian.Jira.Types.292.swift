import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RequiredMappingByWorkflows: Hashable, Sendable, JSON.Coded {
        @Named("sourceWorkflowId")
        public var sourceWorkflowId: String?
        @Named("statusIds")
        public var statusIds: [String]?
        @Named("targetWorkflowId")
        public var targetWorkflowId: String?

        public init(sourceWorkflowId: String? = nil, statusIds: [String]? = nil, targetWorkflowId: String? = nil) {
            self.sourceWorkflowId = sourceWorkflowId
            self.statusIds = statusIds
            self.targetWorkflowId = targetWorkflowId
        }
    }
}

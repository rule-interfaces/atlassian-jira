public import Atlassian_Jira_Types_1
import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MappingsByWorkflow: Hashable, Sendable, JSON.Coded {
        @Named("newWorkflowId")
        public var newWorkflowId: String
        @Named("oldWorkflowId")
        public var oldWorkflowId: String
        @Named("statusMappings")
        public var statusMappings: [Atlassian.Jira.WorkflowAssociationStatusMapping]

        public init(newWorkflowId: String, oldWorkflowId: String, statusMappings: [Atlassian.Jira.WorkflowAssociationStatusMapping]) {
            self.newWorkflowId = newWorkflowId
            self.oldWorkflowId = oldWorkflowId
            self.statusMappings = statusMappings
        }
    }
}

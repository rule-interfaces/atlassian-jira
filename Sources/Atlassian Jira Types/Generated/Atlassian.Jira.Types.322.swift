public import Atlassian_Jira_Types_1
import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkflowPreviewStatus: Hashable, Sendable, JSON.Coded {
        @Named("approvalConfiguration")
        public var approvalConfiguration: Atlassian.Jira.ApprovalConfigurationPreview?
        public var deprecated: Bool?
        public var layout: Atlassian.Jira.WorkflowPreviewLayout?
        @Named("statusReference")
        public var statusReference: String?

        public init(
            approvalConfiguration: Atlassian.Jira.ApprovalConfigurationPreview? = nil,
            deprecated: Bool? = nil,
            layout: Atlassian.Jira.WorkflowPreviewLayout? = nil,
            statusReference: String? = nil
        ) {
            self.approvalConfiguration = approvalConfiguration
            self.deprecated = deprecated
            self.layout = layout
            self.statusReference = statusReference
        }
    }
}

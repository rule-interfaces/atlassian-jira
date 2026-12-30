public import Atlassian_Jira_Types_1
import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkflowReferenceStatus: Hashable, Sendable, JSON.Coded {
        @Named("approvalConfiguration")
        public var approvalConfiguration: Atlassian.Jira.ApprovalConfiguration?
        public var deprecated: Bool?
        public var layout: Atlassian.Jira.WorkflowStatusLayout?
        public var properties: [String: String]?
        @Named("statusReference")
        public var statusReference: String?

        public init(
            approvalConfiguration: Atlassian.Jira.ApprovalConfiguration? = nil,
            deprecated: Bool? = nil,
            layout: Atlassian.Jira.WorkflowStatusLayout? = nil,
            properties: [String: String]? = nil,
            statusReference: String? = nil
        ) {
            self.approvalConfiguration = approvalConfiguration
            self.deprecated = deprecated
            self.layout = layout
            self.properties = properties
            self.statusReference = statusReference
        }
    }
}

public import Atlassian_Jira_Types_1
import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StatusLayoutUpdate: Hashable, Sendable, JSON.Coded {
        public var properties: [String: String]
        @Named("statusReference")
        public var statusReference: String
        @Named("approvalConfiguration")
        public var approvalConfiguration: Atlassian.Jira.ApprovalConfiguration?
        public var layout: Atlassian.Jira.WorkflowLayout?
        @JSON_Macros::Rest
        public var additional: [String: JSON]

        public init(
            properties: [String: String],
            statusReference: String,
            approvalConfiguration: Atlassian.Jira.ApprovalConfiguration? = nil,
            layout: Atlassian.Jira.WorkflowLayout? = nil,
            additional: [String: JSON] = [:]
        ) {
            self.properties = properties
            self.statusReference = statusReference
            self.approvalConfiguration = approvalConfiguration
            self.layout = layout
            self.additional = additional
        }
    }
}

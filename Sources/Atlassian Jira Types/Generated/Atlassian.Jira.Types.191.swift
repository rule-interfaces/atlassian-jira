public import Atlassian_Jira_Types_1
import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkflowUpdate: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var statuses: [Atlassian.Jira.StatusLayoutUpdate]
        public var transitions: [Atlassian.Jira.TransitionUpdate]
        public var version: Atlassian.Jira.DocumentVersion
        @Named("changeSummary")
        public var changeSummary: String?
        @Named("defaultStatusMappings")
        public var defaultStatusMappings: [Atlassian.Jira.StatusMigration]?
        public var description: String?
        @Named("loopedTransitionContainerLayout")
        public var loopedTransitionContainerLayout: Atlassian.Jira.WorkflowLayout?
        @Named("startPointLayout")
        public var startPointLayout: Atlassian.Jira.WorkflowLayout?
        @Named("statusMappings")
        public var statusMappings: [Atlassian.Jira.StatusMappingDTO]?
        @JSON_Macros::Rest
        public var additional: [String: JSON]

        public init(
            id: String,
            statuses: [Atlassian.Jira.StatusLayoutUpdate],
            transitions: [Atlassian.Jira.TransitionUpdate],
            version: Atlassian.Jira.DocumentVersion,
            changeSummary: String? = nil,
            defaultStatusMappings: [Atlassian.Jira.StatusMigration]? = nil,
            description: String? = nil,
            loopedTransitionContainerLayout: Atlassian.Jira.WorkflowLayout? = nil,
            startPointLayout: Atlassian.Jira.WorkflowLayout? = nil,
            statusMappings: [Atlassian.Jira.StatusMappingDTO]? = nil,
            additional: [String: JSON] = [:]
        ) {
            self.id = id
            self.statuses = statuses
            self.transitions = transitions
            self.version = version
            self.changeSummary = changeSummary
            self.defaultStatusMappings = defaultStatusMappings
            self.description = description
            self.loopedTransitionContainerLayout = loopedTransitionContainerLayout
            self.startPointLayout = startPointLayout
            self.statusMappings = statusMappings
            self.additional = additional
        }
    }
}

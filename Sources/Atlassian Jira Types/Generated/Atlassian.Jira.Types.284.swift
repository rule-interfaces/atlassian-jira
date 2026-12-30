public import Atlassian_Jira_Types_1
import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkflowDocument: Hashable, Sendable, JSON.Coded {
        @Named("changeSummary")
        public var changeSummary: Atlassian.Jira.WorkflowChangeSummary?
        public var created: String?
        public var description: String?
        public var id: String?
        @Named("lastUpdateAuthorAAID")
        public var lastUpdateAuthorAaid: String?
        @Named("loopedTransitionContainerLayout")
        public var loopedTransitionContainerLayout: Atlassian.Jira.WorkflowLayout?
        public var name: String?
        public var scope: Atlassian.Jira.WorkflowScope?
        @Named("startPointLayout")
        public var startPointLayout: Atlassian.Jira.WorkflowLayout?
        public var statuses: [Atlassian.Jira.WorkflowReferenceStatus]?
        public var transitions: [Atlassian.Jira.WorkflowTransitions]?
        public var updated: String?
        public var version: Atlassian.Jira.DocumentVersion?

        public init(
            changeSummary: Atlassian.Jira.WorkflowChangeSummary? = nil,
            created: String? = nil,
            description: String? = nil,
            id: String? = nil,
            lastUpdateAuthorAaid: String? = nil,
            loopedTransitionContainerLayout: Atlassian.Jira.WorkflowLayout? = nil,
            name: String? = nil,
            scope: Atlassian.Jira.WorkflowScope? = nil,
            startPointLayout: Atlassian.Jira.WorkflowLayout? = nil,
            statuses: [Atlassian.Jira.WorkflowReferenceStatus]? = nil,
            transitions: [Atlassian.Jira.WorkflowTransitions]? = nil,
            updated: String? = nil,
            version: Atlassian.Jira.DocumentVersion? = nil
        ) {
            self.changeSummary = changeSummary
            self.created = created
            self.description = description
            self.id = id
            self.lastUpdateAuthorAaid = lastUpdateAuthorAaid
            self.loopedTransitionContainerLayout = loopedTransitionContainerLayout
            self.name = name
            self.scope = scope
            self.startPointLayout = startPointLayout
            self.statuses = statuses
            self.transitions = transitions
            self.updated = updated
            self.version = version
        }
    }
}

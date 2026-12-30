public import Atlassian_Jira_Types_1
import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct JiraWorkflow: Hashable, Sendable, JSON.Coded {
        public var created: String?
        public var description: String?
        public var id: String?
        @Named("isEditable")
        public var isEditable: Bool?
        @Named("loopedTransitionContainerLayout")
        public var loopedTransitionContainerLayout: Atlassian.Jira.WorkflowLayout?
        public var name: String?
        public var scope: Atlassian.Jira.WorkflowScope?
        @Named("startPointLayout")
        public var startPointLayout: Atlassian.Jira.WorkflowLayout?
        public var statuses: [Atlassian.Jira.WorkflowReferenceStatus]?
        @Named("taskId")
        public var taskId: String?
        public var transitions: [Atlassian.Jira.WorkflowTransitions]?
        public var updated: String?
        public var version: Atlassian.Jira.DocumentVersion?

        public init(
            created: String? = nil,
            description: String? = nil,
            id: String? = nil,
            isEditable: Bool? = nil,
            loopedTransitionContainerLayout: Atlassian.Jira.WorkflowLayout? = nil,
            name: String? = nil,
            scope: Atlassian.Jira.WorkflowScope? = nil,
            startPointLayout: Atlassian.Jira.WorkflowLayout? = nil,
            statuses: [Atlassian.Jira.WorkflowReferenceStatus]? = nil,
            taskId: String? = nil,
            transitions: [Atlassian.Jira.WorkflowTransitions]? = nil,
            updated: String? = nil,
            version: Atlassian.Jira.DocumentVersion? = nil
        ) {
            self.created = created
            self.description = description
            self.id = id
            self.isEditable = isEditable
            self.loopedTransitionContainerLayout = loopedTransitionContainerLayout
            self.name = name
            self.scope = scope
            self.startPointLayout = startPointLayout
            self.statuses = statuses
            self.taskId = taskId
            self.transitions = transitions
            self.updated = updated
            self.version = version
        }
    }
}

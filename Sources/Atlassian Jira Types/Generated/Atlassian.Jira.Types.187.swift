public import Atlassian_Jira_Types_1
import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkflowCreate: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var statuses: [Atlassian.Jira.StatusLayoutUpdate]
        public var transitions: [Atlassian.Jira.TransitionUpdate]
        public var description: String?
        @Named("loopedTransitionContainerLayout")
        public var loopedTransitionContainerLayout: Atlassian.Jira.WorkflowLayout?
        @Named("startPointLayout")
        public var startPointLayout: Atlassian.Jira.WorkflowLayout?

        public init(
            name: String,
            statuses: [Atlassian.Jira.StatusLayoutUpdate],
            transitions: [Atlassian.Jira.TransitionUpdate],
            description: String? = nil,
            loopedTransitionContainerLayout: Atlassian.Jira.WorkflowLayout? = nil,
            startPointLayout: Atlassian.Jira.WorkflowLayout? = nil
        ) {
            self.name = name
            self.statuses = statuses
            self.transitions = transitions
            self.description = description
            self.loopedTransitionContainerLayout = loopedTransitionContainerLayout
            self.startPointLayout = startPointLayout
        }
    }
}

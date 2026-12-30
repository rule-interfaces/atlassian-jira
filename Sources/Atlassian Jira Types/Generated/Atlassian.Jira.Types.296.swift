public import Atlassian_Jira_Types_1
import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkflowPreview: Hashable, Sendable, JSON.Coded {
        public var description: String?
        public var id: String?
        @Named("loopedTransitionContainerLayout")
        public var loopedTransitionContainerLayout: Atlassian.Jira.WorkflowPreviewLayout?
        public var name: String?
        @Named("queryContext")
        public var queryContext: [Atlassian.Jira.ProjectIssueTypeQueryContext]?
        public var scope: Atlassian.Jira.WorkflowPreviewScope?
        @Named("startPointLayout")
        public var startPointLayout: Atlassian.Jira.WorkflowPreviewLayout?
        public var statuses: [Atlassian.Jira.WorkflowPreviewStatus]?
        public var transitions: [Atlassian.Jira.TransitionPreview]?
        public var version: Atlassian.Jira.WorkflowDocumentVersion?

        public init(
            description: String? = nil,
            id: String? = nil,
            loopedTransitionContainerLayout: Atlassian.Jira.WorkflowPreviewLayout? = nil,
            name: String? = nil,
            queryContext: [Atlassian.Jira.ProjectIssueTypeQueryContext]? = nil,
            scope: Atlassian.Jira.WorkflowPreviewScope? = nil,
            startPointLayout: Atlassian.Jira.WorkflowPreviewLayout? = nil,
            statuses: [Atlassian.Jira.WorkflowPreviewStatus]? = nil,
            transitions: [Atlassian.Jira.TransitionPreview]? = nil,
            version: Atlassian.Jira.WorkflowDocumentVersion? = nil
        ) {
            self.description = description
            self.id = id
            self.loopedTransitionContainerLayout = loopedTransitionContainerLayout
            self.name = name
            self.queryContext = queryContext
            self.scope = scope
            self.startPointLayout = startPointLayout
            self.statuses = statuses
            self.transitions = transitions
            self.version = version
        }
    }
}

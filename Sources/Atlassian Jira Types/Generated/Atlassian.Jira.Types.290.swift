public import Atlassian_Jira_Types_1
import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct JiraWorkflowStatus: Hashable, Sendable, JSON.Coded {
        public var description: String?
        public var id: String?
        public var name: String?
        public var scope: Atlassian.Jira.WorkflowScope?
        @Named("statusCategory")
        public var statusCategory: Atlassian.Jira.JiraWorkflowStatus.StatusCategory?
        @Named("statusReference")
        public var statusReference: String?

        public init(
            description: String? = nil,
            id: String? = nil,
            name: String? = nil,
            scope: Atlassian.Jira.WorkflowScope? = nil,
            statusCategory: Atlassian.Jira.JiraWorkflowStatus.StatusCategory? = nil,
            statusReference: String? = nil
        ) {
            self.description = description
            self.id = id
            self.name = name
            self.scope = scope
            self.statusCategory = statusCategory
            self.statusReference = statusReference
        }
    }
}

extension Atlassian.Jira.JiraWorkflowStatus.StatusCategory {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "TODO": .todo
            case "IN_PROGRESS": .inProgress
            case "DONE": .done
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .todo: "TODO"
        case .inProgress: "IN_PROGRESS"
        case .done: "DONE"
        case .other(let value): value
        }
    }
}

extension Atlassian.Jira.JiraWorkflowStatus {
    public enum StatusCategory: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case todo
        case inProgress
        case done
        case other(String)
    }
}

public import Atlassian_Jira_Types_1
import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct JiraWorkflowPreviewStatus: Hashable, Sendable, JSON.Coded {
        public var description: String?
        public var id: String?
        public var name: String?
        @Named("rawName")
        public var rawName: String?
        public var scope: Atlassian.Jira.WorkflowPreviewScope?
        @Named("statusCategory")
        public var statusCategory: Atlassian.Jira.JiraWorkflowPreviewStatus.StatusCategory?
        @Named("statusReference")
        public var statusReference: String?

        public init(
            description: String? = nil,
            id: String? = nil,
            name: String? = nil,
            rawName: String? = nil,
            scope: Atlassian.Jira.WorkflowPreviewScope? = nil,
            statusCategory: Atlassian.Jira.JiraWorkflowPreviewStatus.StatusCategory? = nil,
            statusReference: String? = nil
        ) {
            self.description = description
            self.id = id
            self.name = name
            self.rawName = rawName
            self.scope = scope
            self.statusCategory = statusCategory
            self.statusReference = statusReference
        }
    }
}

extension Atlassian.Jira.JiraWorkflowPreviewStatus.StatusCategory {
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

extension Atlassian.Jira.JiraWorkflowPreviewStatus {
    public enum StatusCategory: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case todo
        case inProgress
        case done
        case other(String)
    }
}

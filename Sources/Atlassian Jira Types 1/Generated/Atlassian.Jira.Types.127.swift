import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkflowStatusUpdate: Hashable, Sendable, JSON.Coded {
        public var name: String
        @Named("statusCategory")
        public var statusCategory: Atlassian.Jira.WorkflowStatusUpdate.StatusCategory
        @Named("statusReference")
        public var statusReference: String
        public var description: String?
        public var id: String?
        @JSON_Macros::Rest
        public var additional: [String: JSON]

        public init(
            name: String,
            statusCategory: Atlassian.Jira.WorkflowStatusUpdate.StatusCategory,
            statusReference: String,
            description: String? = nil,
            id: String? = nil,
            additional: [String: JSON] = [:]
        ) {
            self.name = name
            self.statusCategory = statusCategory
            self.statusReference = statusReference
            self.description = description
            self.id = id
            self.additional = additional
        }
    }
}

extension Atlassian.Jira.WorkflowStatusUpdate.StatusCategory {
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

extension Atlassian.Jira.WorkflowStatusUpdate {
    public enum StatusCategory: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case todo
        case inProgress
        case done
        case other(String)
    }
}

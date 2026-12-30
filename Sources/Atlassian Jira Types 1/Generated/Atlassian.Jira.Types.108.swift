import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StatusCreate: Hashable, Sendable, JSON.Coded {
        public var name: String
        @Named("statusCategory")
        public var statusCategory: Atlassian.Jira.StatusCreate.StatusCategory
        public var description: String?

        public init(name: String, statusCategory: Atlassian.Jira.StatusCreate.StatusCategory, description: String? = nil) {
            self.name = name
            self.statusCategory = statusCategory
            self.description = description
        }
    }
}

extension Atlassian.Jira.StatusCreate.StatusCategory {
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

extension Atlassian.Jira.StatusCreate {
    public enum StatusCategory: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case todo
        case inProgress
        case done
        case other(String)
    }
}

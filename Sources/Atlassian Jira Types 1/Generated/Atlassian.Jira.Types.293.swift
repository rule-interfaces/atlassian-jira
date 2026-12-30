public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StatusMetadata: Hashable, Sendable, JSON.Coded {
        public var category: Atlassian.Jira.StatusMetadata.Category?
        public var id: String?
        public var name: String?

        public init(category: Atlassian.Jira.StatusMetadata.Category? = nil, id: String? = nil, name: String? = nil) {
            self.category = category
            self.id = id
            self.name = name
        }
    }
}

extension Atlassian.Jira.StatusMetadata.Category {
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

extension Atlassian.Jira.StatusMetadata {
    public enum Category: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case todo
        case inProgress
        case done
        case other(String)
    }
}

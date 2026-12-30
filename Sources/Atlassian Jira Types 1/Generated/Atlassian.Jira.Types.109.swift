import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StatusUpdate: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var name: String
        @Named("statusCategory")
        public var statusCategory: Atlassian.Jira.StatusUpdate.StatusCategory
        public var description: String?
        @JSON_Macros::Rest
        public var additional: [String: JSON]

        public init(id: String, name: String, statusCategory: Atlassian.Jira.StatusUpdate.StatusCategory, description: String? = nil, additional: [String: JSON] = [:]) {
            self.id = id
            self.name = name
            self.statusCategory = statusCategory
            self.description = description
            self.additional = additional
        }
    }
}

extension Atlassian.Jira.StatusUpdate.StatusCategory {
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

extension Atlassian.Jira.StatusUpdate {
    public enum StatusCategory: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case todo
        case inProgress
        case done
        case other(String)
    }
}

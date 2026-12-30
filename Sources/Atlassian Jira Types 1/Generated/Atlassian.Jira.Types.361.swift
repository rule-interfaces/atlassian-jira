import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StatusPayload: Hashable, Sendable, JSON.Coded {
        public var description: String?
        public var name: String?
        @Named("onConflict")
        public var onConflict: Atlassian.Jira.StatusPayload.OnConflict?
        public var pcri: String?
        public var scope: String?
        @Named("statusCategory")
        public var statusCategory: Atlassian.Jira.StatusPayload.StatusCategory?

        public init(
            description: String? = nil,
            name: String? = nil,
            onConflict: Atlassian.Jira.StatusPayload.OnConflict? = nil,
            pcri: String? = nil,
            scope: String? = nil,
            statusCategory: Atlassian.Jira.StatusPayload.StatusCategory? = nil
        ) {
            self.description = description
            self.name = name
            self.onConflict = onConflict
            self.pcri = pcri
            self.scope = scope
            self.statusCategory = statusCategory
        }
    }
}

extension Atlassian.Jira.StatusPayload.OnConflict {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "FAIL": .fail
            case "USE": .use
            case "NEW": .new
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .fail: "FAIL"
        case .use: "USE"
        case .new: "NEW"
        case .other(let value): value
        }
    }
}

extension Atlassian.Jira.StatusPayload.StatusCategory {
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

extension Atlassian.Jira.StatusPayload {
    public enum OnConflict: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fail
        case use
        case new
        case other(String)
    }
}

extension Atlassian.Jira.StatusPayload {
    public enum StatusCategory: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case todo
        case inProgress
        case done
        case other(String)
    }
}

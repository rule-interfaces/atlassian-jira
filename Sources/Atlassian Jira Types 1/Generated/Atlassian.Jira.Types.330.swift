public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProjectScope: Hashable, Sendable, JSON.Coded {
        public var attributes: [Atlassian.Jira.ProjectScope.Attributes]?
        public var id: Int64?

        public init(attributes: [Atlassian.Jira.ProjectScope.Attributes]? = nil, id: Int64? = nil) {
            self.attributes = attributes
            self.id = id
        }
    }
}

extension Atlassian.Jira.ProjectScope.Attributes {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "notSelectable": .notSelectable
            case "defaultValue": .defaultValue
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .notSelectable: "notSelectable"
        case .defaultValue: "defaultValue"
        case .other(let value): value
        }
    }
}

extension Atlassian.Jira.ProjectScope {
    public enum Attributes: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case notSelectable
        case defaultValue
        case other(String)
    }
}

public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GlobalScope: Hashable, Sendable, JSON.Coded {
        public var attributes: [Atlassian.Jira.GlobalScope.Attributes]?

        public init(attributes: [Atlassian.Jira.GlobalScope.Attributes]? = nil) {
            self.attributes = attributes
        }
    }
}

extension Atlassian.Jira.GlobalScope.Attributes {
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

extension Atlassian.Jira.GlobalScope {
    public enum Attributes: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case notSelectable
        case defaultValue
        case other(String)
    }
}

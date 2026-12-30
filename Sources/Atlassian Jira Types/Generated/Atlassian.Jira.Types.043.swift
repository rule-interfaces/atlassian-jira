public import Atlassian_Jira_Types_1
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssueFieldOptionConfiguration: Hashable, Sendable, JSON.Coded {
        public var attributes: [Atlassian.Jira.IssueFieldOptionConfiguration.Attributes]?
        public var scope: Atlassian.Jira.IssueFieldOptionScope?

        public init(attributes: [Atlassian.Jira.IssueFieldOptionConfiguration.Attributes]? = nil, scope: Atlassian.Jira.IssueFieldOptionScope? = nil) {
            self.attributes = attributes
            self.scope = scope
        }
    }
}

extension Atlassian.Jira.IssueFieldOptionConfiguration.Attributes {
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

extension Atlassian.Jira.IssueFieldOptionConfiguration {
    public enum Attributes: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case notSelectable
        case defaultValue
        case other(String)
    }
}

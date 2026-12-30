public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GroupLabel: Hashable, Sendable, JSON.Coded {
        public var text: String?
        public var title: String?
        public var type: Atlassian.Jira.GroupLabel.TypeValue?

        public init(text: String? = nil, title: String? = nil, type: Atlassian.Jira.GroupLabel.TypeValue? = nil) {
            self.text = text
            self.title = title
            self.type = type
        }
    }
}

extension Atlassian.Jira.GroupLabel.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ADMIN": .admin
            case "SINGLE": .single
            case "MULTIPLE": .multiple
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .admin: "ADMIN"
        case .single: "SINGLE"
        case .multiple: "MULTIPLE"
        case .other(let value): value
        }
    }
}

extension Atlassian.Jira.GroupLabel {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case admin
        case single
        case multiple
        case other(String)
    }
}

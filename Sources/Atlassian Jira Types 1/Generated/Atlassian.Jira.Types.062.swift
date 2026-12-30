public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Visibility: Hashable, Sendable, JSON.Coded {
        public var identifier: String?
        public var type: Atlassian.Jira.Visibility.TypeValue?
        public var value: String?
        @JSON_Macros::Rest
        public var additional: [String: JSON]

        public init(identifier: String? = nil, type: Atlassian.Jira.Visibility.TypeValue? = nil, value: String? = nil, additional: [String: JSON] = [:]) {
            self.identifier = identifier
            self.type = type
            self.value = value
            self.additional = additional
        }
    }
}

extension Atlassian.Jira.Visibility.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "group": .group
            case "role": .role
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .group: "group"
        case .role: "role"
        case .other(let value): value
        }
    }
}

extension Atlassian.Jira.Visibility {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case group
        case role
        case other(String)
    }
}

public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityLevelMemberPayload: Hashable, Sendable, JSON.Coded {
        public var parameter: String?
        public var type: Atlassian.Jira.SecurityLevelMemberPayload.TypeValue?

        public init(parameter: String? = nil, type: Atlassian.Jira.SecurityLevelMemberPayload.TypeValue? = nil) {
            self.parameter = parameter
            self.type = type
        }
    }
}

extension Atlassian.Jira.SecurityLevelMemberPayload.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "group": .group
            case "reporter": .reporter
            case "users": .users
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .group: "group"
        case .reporter: "reporter"
        case .users: "users"
        case .other(let value): value
        }
    }
}

extension Atlassian.Jira.SecurityLevelMemberPayload {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case group
        case reporter
        case users
        case other(String)
    }
}

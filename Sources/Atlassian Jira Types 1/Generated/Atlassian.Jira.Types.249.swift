public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreatePermissionHolderRequest: Hashable, Sendable, JSON.Coded {
        public var type: Atlassian.Jira.CreatePermissionHolderRequest.TypeValue
        public var value: String

        public init(type: Atlassian.Jira.CreatePermissionHolderRequest.TypeValue, value: String) {
            self.type = type
            self.value = value
        }
    }
}

extension Atlassian.Jira.CreatePermissionHolderRequest.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Group": .group
            case "AccountId": .accountId
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .group: "Group"
        case .accountId: "AccountId"
        case .other(let value): value
        }
    }
}

extension Atlassian.Jira.CreatePermissionHolderRequest {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case group
        case accountId
        case other(String)
    }
}

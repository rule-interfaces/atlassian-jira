public import Atlassian_Jira_Types_1
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetPermissionResponse: Hashable, Sendable, JSON.Coded {
        public var holder: Atlassian.Jira.GetPermissionHolderResponse
        public var type: Atlassian.Jira.GetPermissionResponse.TypeValue

        public init(holder: Atlassian.Jira.GetPermissionHolderResponse, type: Atlassian.Jira.GetPermissionResponse.TypeValue) {
            self.holder = holder
            self.type = type
        }
    }
}

extension Atlassian.Jira.GetPermissionResponse.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "View": .view
            case "Edit": .edit
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .view: "View"
        case .edit: "Edit"
        case .other(let value): value
        }
    }
}

extension Atlassian.Jira.GetPermissionResponse {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case view
        case edit
        case other(String)
    }
}

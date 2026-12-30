public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreatePermissionRequest: Hashable, Sendable, JSON.Coded {
        public var holder: Atlassian.Jira.CreatePermissionHolderRequest
        public var type: Atlassian.Jira.CreatePermissionRequest.TypeValue

        public init(holder: Atlassian.Jira.CreatePermissionHolderRequest, type: Atlassian.Jira.CreatePermissionRequest.TypeValue) {
            self.holder = holder
            self.type = type
        }
    }
}

extension Atlassian.Jira.CreatePermissionRequest.TypeValue {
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

extension Atlassian.Jira.CreatePermissionRequest {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case view
        case edit
        case other(String)
    }
}

import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BulkEditShareableEntityResponse: Hashable, Sendable, JSON.Coded {
        public var action: Atlassian.Jira.BulkEditShareableEntityResponse.Action
        @Named("entityErrors")
        public var entityErrors: [String: Atlassian.Jira.BulkEditActionError]?

        public init(action: Atlassian.Jira.BulkEditShareableEntityResponse.Action, entityErrors: [String: Atlassian.Jira.BulkEditActionError]? = nil) {
            self.action = action
            self.entityErrors = entityErrors
        }
    }
}

extension Atlassian.Jira.BulkEditShareableEntityResponse.Action {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "changeOwner": .changeOwner
            case "changePermission": .changePermission
            case "addPermission": .addPermission
            case "removePermission": .removePermission
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .changeOwner: "changeOwner"
        case .changePermission: "changePermission"
        case .addPermission: "addPermission"
        case .removePermission: "removePermission"
        case .other(let value): value
        }
    }
}

extension Atlassian.Jira.BulkEditShareableEntityResponse {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case changeOwner
        case changePermission
        case addPermission
        case removePermission
        case other(String)
    }
}

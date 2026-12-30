public import Atlassian_Jira_Types
public import Atlassian_Jira_Types_1
import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension AtlassianJiraContracts1.Dashboard.Bulk {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Edit: Edit.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(
                _ request: AtlassianJiraContracts1.Dashboard.Bulk.Edit.RequestValues.CallAsFunction
            ) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.BulkEditShareableEntityResponse
        }
    }
}

extension AtlassianJiraContracts1.Dashboard.Bulk.Edit: HTTP.Interface {}

extension AtlassianJiraContracts1.Dashboard.Bulk.Edit.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "rest/api/3/dashboard/bulk/edit"
        HTTP.Body.json(AtlassianJiraContracts1.Dashboard.Bulk.Edit.RequestValues.CallAsFunction.self)
    }
}

extension AtlassianJiraContracts1.Dashboard.Bulk.Edit {
    public enum RequestValues {}
}

extension AtlassianJiraContracts1.Dashboard.Bulk.Edit.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var action: AtlassianJiraContracts1.Dashboard.Bulk.Edit.RequestValues.CallAsFunction.Action
        @Named("entityIds")
        public var entityIds: [Int64]
        @Named("changeOwnerDetails")
        public var changeOwnerDetails: Atlassian.Jira.BulkChangeOwnerDetails?
        @Named("extendAdminPermissions")
        public var extendAdminPermissions: Bool?
        @Named("permissionDetails")
        public var permissionDetails: Atlassian.Jira.PermissionDetails?

        public init(
            action: AtlassianJiraContracts1.Dashboard.Bulk.Edit.RequestValues.CallAsFunction.Action,
            entityIds: [Int64],
            changeOwnerDetails: Atlassian.Jira.BulkChangeOwnerDetails? = nil,
            extendAdminPermissions: Bool? = nil,
            permissionDetails: Atlassian.Jira.PermissionDetails? = nil
        ) {
            self.action = action
            self.entityIds = entityIds
            self.changeOwnerDetails = changeOwnerDetails
            self.extendAdminPermissions = extendAdminPermissions
            self.permissionDetails = permissionDetails
        }
    }
}

extension AtlassianJiraContracts1.Dashboard.Bulk.Edit.RequestValues.CallAsFunction.Action {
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

extension AtlassianJiraContracts1.Dashboard.Bulk.Edit.RequestValues.CallAsFunction {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case changeOwner
        case changePermission
        case addPermission
        case removePermission
        case other(String)
    }
}

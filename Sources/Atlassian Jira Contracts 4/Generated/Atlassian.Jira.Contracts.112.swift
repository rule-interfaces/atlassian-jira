public import Atlassian_Jira_Types
public import Atlassian_Jira_Types_1
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension AtlassianJiraContracts4.Rest.Forge.V1.App {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Properties: Properties.Interface, Sendable {
        public protocol Interface {
            func list() async throws(Atlassian.Jira.Failure) -> AtlassianJiraContracts4.Rest.Forge.V1.App.Properties.Reply.List
            func get(propertyKey: String) async throws(Atlassian.Jira.Failure) -> AtlassianJiraContracts4.Rest.Forge.V1.App.Properties.Reply.Get
            func update(propertyKey: String, _ request: JSON) async throws(Atlassian.Jira.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Atlassian.Jira.OperationMessage>
            func delete(propertyKey: String) async throws(Atlassian.Jira.Failure)
        }
    }
}

extension AtlassianJiraContracts4.Rest.Forge.V1.App.Properties: HTTP.Interface {}

extension AtlassianJiraContracts4.Rest.Forge.V1.App.Properties.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "rest/forge/1/app/properties"
    }
}

extension AtlassianJiraContracts4.Rest.Forge.V1.App.Properties.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "rest/forge/1/app/properties"
        \.propertyKey
    }
}

extension AtlassianJiraContracts4.Rest.Forge.V1.App.Properties.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "rest/forge/1/app/properties"
        \.propertyKey
        HTTP.Body.json(JSON.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.JSON<Atlassian.Jira.OperationMessage.Codec>>, Atlassian.Jira.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.JSON(Atlassian.Jira.OperationMessage.coder)), or: Atlassian.Jira.Failure.refusal)
    }
}

extension AtlassianJiraContracts4.Rest.Forge.V1.App.Properties.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "rest/forge/1/app/properties"
        \.propertyKey
    }
}

extension AtlassianJiraContracts4.Rest.Forge.V1.App.Properties {
    public enum Reply {}
}

extension AtlassianJiraContracts4.Rest.Forge.V1.App.Properties.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var keys: [AtlassianJiraContracts4.Rest.Forge.V1.App.Properties.Reply.List.Keys]?

        public init(keys: [AtlassianJiraContracts4.Rest.Forge.V1.App.Properties.Reply.List.Keys]? = nil) {
            self.keys = keys
        }
    }
}

extension AtlassianJiraContracts4.Rest.Forge.V1.App.Properties.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var key: String?
        public var value: JSON?

        public init(key: String? = nil, value: JSON? = nil) {
            self.key = key
            self.value = value
        }
    }
}

extension AtlassianJiraContracts4.Rest.Forge.V1.App.Properties.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Keys: Hashable, Sendable, JSON.Coded {
        public var key: String?
        public var `self`: String?

        public init(key: String? = nil, self _self: String? = nil) {
            self.key = key
            self.`self` = _self
        }
    }
}

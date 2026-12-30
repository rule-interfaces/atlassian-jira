public import Atlassian_Jira_Types
public import Atlassian_Jira_Types_1
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON

extension AtlassianJiraContracts4.Rest.AtlassianConnect.V1.Addons {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Properties: Properties.Interface, Sendable {
        public protocol Interface {
            func list(addonKey: String) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.PropertyKeys
            func get(addonKey: String, propertyKey: String) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.EntityProperty
            func update(addonKey: String, propertyKey: String, _ request: JSON) async throws(Atlassian.Jira.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Atlassian.Jira.OperationMessage>
            func delete(addonKey: String, propertyKey: String) async throws(Atlassian.Jira.Failure)
        }
    }
}

extension AtlassianJiraContracts4.Rest.AtlassianConnect.V1.Addons.Properties: HTTP.Interface {}

extension AtlassianJiraContracts4.Rest.AtlassianConnect.V1.Addons.Properties.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "rest/atlassian-connect/1/addons"
        \.addonKey
        "properties"
    }
}

extension AtlassianJiraContracts4.Rest.AtlassianConnect.V1.Addons.Properties.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "rest/atlassian-connect/1/addons"
        \.addonKey
        "properties"
        \.propertyKey
    }
}

extension AtlassianJiraContracts4.Rest.AtlassianConnect.V1.Addons.Properties.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "rest/atlassian-connect/1/addons"
        \.addonKey
        "properties"
        \.propertyKey
        HTTP.Body.json(JSON.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.JSON<Atlassian.Jira.OperationMessage.Codec>>, Atlassian.Jira.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.JSON(Atlassian.Jira.OperationMessage.coder)), or: Atlassian.Jira.Failure.refusal)
    }
}

extension AtlassianJiraContracts4.Rest.AtlassianConnect.V1.Addons.Properties.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "rest/atlassian-connect/1/addons"
        \.addonKey
        "properties"
        \.propertyKey
    }
}

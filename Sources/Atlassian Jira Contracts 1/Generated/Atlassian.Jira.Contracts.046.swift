public import Atlassian_Jira_Types
public import Atlassian_Jira_Types_1
public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
import JSON

extension AtlassianJiraContracts1.Config.Fieldschemes.Fields {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Parameters: Parameters.Interface, Sendable {
        public protocol Interface {
            func update(
                _ request: [String: [Atlassian.Jira.UpdateFieldSchemeParametersRequest]]
            ) async throws(Atlassian.Jira.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Atlassian.Jira.UpdateFieldSchemeParametersResponse?>
            func delete() async throws(Atlassian.Jira.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, AtlassianJiraContracts1.Config.Fieldschemes.Fields.Parameters.Reply.DeleteReply>
            func get(id: Int64, fieldId: String) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.GetFieldAssociationParametersResponse
        }
    }
}

extension AtlassianJiraContracts1.Config.Fieldschemes.Fields.Parameters: HTTP.Interface {}

extension AtlassianJiraContracts1.Config.Fieldschemes.Fields.Parameters.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "rest/api/3/config/fieldschemes/fields/parameters"
        HTTP.Body.json([String: [Atlassian.Jira.UpdateFieldSchemeParametersRequest]].self)
    }

    public static var reply:
        HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.Optional<HTTP.Reply.JSON<Atlassian.Jira.UpdateFieldSchemeParametersResponse.Codec>>>, Atlassian.Jira.Failure.Refusal>
    {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.Optional(HTTP.Reply.JSON(Atlassian.Jira.UpdateFieldSchemeParametersResponse.coder))), or: Atlassian.Jira.Failure.refusal)
    }
}

extension AtlassianJiraContracts1.Config.Fieldschemes.Fields.Parameters.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "rest/api/3/config/fieldschemes/fields/parameters"
    }

    public static var reply:
        HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.Cases<AtlassianJiraContracts1.Config.Fieldschemes.Fields.Parameters.Reply.DeleteReply>>, Atlassian.Jira.Failure.Refusal>
    {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), AtlassianJiraContracts1.Config.Fieldschemes.Fields.Parameters.Reply.DeleteReply.coder), or: Atlassian.Jira.Failure.refusal)
    }
}

extension AtlassianJiraContracts1.Config.Fieldschemes.Fields.Parameters.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "rest/api/3/config/fieldschemes"
        \.id
        "fields"
        \.fieldId
        "parameters"
    }
}

extension AtlassianJiraContracts1.Config.Fieldschemes.Fields.Parameters {
    public enum Reply {}
}

extension AtlassianJiraContracts1.Config.Fieldschemes.Fields.Parameters.Reply {
    public enum DeleteReply: Hashable, Sendable {
        case ok
        case noContent
        case multiStatus(Atlassian.Jira.RemoveFieldParametersResult)
    }
}

extension AtlassianJiraContracts1.Config.Fieldschemes.Fields.Parameters.Reply.DeleteReply {
    static var coder: HTTP.Reply.Cases<AtlassianJiraContracts1.Config.Fieldschemes.Fields.Parameters.Reply.DeleteReply> {
        .init(
            reading: { (status: HTTP.Status, reply: inout HTTP.Router.Response) throws(HTTP.Router.Error) in
                switch status.code {
                case 200: .ok
                case 204: .noContent
                case 207: .multiStatus(try HTTP.Reply.JSON(Atlassian.Jira.RemoveFieldParametersResult.coder).parse(&reply))
                default: throw .malformed
                }
            },
            writing: { (value: AtlassianJiraContracts1.Config.Fieldschemes.Fields.Parameters.Reply.DeleteReply, status: HTTP.Status, reply: inout HTTP.Router.Response) throws(HTTP.Router.Error) in
                switch (value, status.code) {
                case (.ok, 200): break
                case (.noContent, 204): break
                case (.multiStatus(let value), 207): try HTTP.Reply.JSON(Atlassian.Jira.RemoveFieldParametersResult.coder).serialize(value, into: &reply)
                default: throw .unprintable
                }
            }
        )
    }
}

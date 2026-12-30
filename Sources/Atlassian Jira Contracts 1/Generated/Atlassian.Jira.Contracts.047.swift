public import Atlassian_Jira_Types
public import Atlassian_Jira_Types_1
import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
import JSON

extension AtlassianJiraContracts1.Config.Fieldschemes {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Fields: Fields.Interface, Sendable {
        public protocol Interface {
            var parameters: AtlassianJiraContracts1.Config.Fieldschemes.Fields.Parameters { get }
            func update(
                _ request: [String: [Atlassian.Jira.UpdateFieldAssociationsRequestItem]]
            ) async throws(Atlassian.Jira.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Atlassian.Jira.FieldSchemeToFieldsResponse?>
            func delete() async throws(Atlassian.Jira.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Atlassian.Jira.MinimalFieldSchemeToFieldsResponse?>
            func list(
                id: Int64,
                _ query: AtlassianJiraContracts1.Config.Fieldschemes.Fields.Request.ListQuery
            ) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.FieldAssociationSchemeFieldSearchResultPage
        }
    }
}

extension AtlassianJiraContracts1.Config.Fieldschemes.Fields: HTTP.Interface {}

extension AtlassianJiraContracts1.Config.Fieldschemes.Fields.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "rest/api/3/config/fieldschemes/fields"
        HTTP.Body.json([String: [Atlassian.Jira.UpdateFieldAssociationsRequestItem]].self)
    }

    public static var reply:
        HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.Optional<HTTP.Reply.JSON<Atlassian.Jira.FieldSchemeToFieldsResponse.Codec>>>, Atlassian.Jira.Failure.Refusal>
    {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.Optional(HTTP.Reply.JSON(Atlassian.Jira.FieldSchemeToFieldsResponse.coder))), or: Atlassian.Jira.Failure.refusal)
    }
}

extension AtlassianJiraContracts1.Config.Fieldschemes.Fields.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "rest/api/3/config/fieldschemes/fields"
    }

    public static var reply:
        HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.Optional<HTTP.Reply.JSON<Atlassian.Jira.MinimalFieldSchemeToFieldsResponse.Codec>>>, Atlassian.Jira.Failure.Refusal>
    {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.Optional(HTTP.Reply.JSON(Atlassian.Jira.MinimalFieldSchemeToFieldsResponse.coder))), or: Atlassian.Jira.Failure.refusal)
    }
}

extension AtlassianJiraContracts1.Config.Fieldschemes.Fields.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "rest/api/3/config/fieldschemes"
        \.id
        "fields"
        HTTP.Query.form(AtlassianJiraContracts1.Config.Fieldschemes.Fields.Request.ListQuery.self)
    }
}

extension AtlassianJiraContracts1.Config.Fieldschemes.Fields {
    public enum Request {}
}

extension AtlassianJiraContracts1.Config.Fieldschemes.Fields.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("startAt")
        public var startAt: Int64?
        @Named("maxResults")
        public var maxResults: Int32?
        @Named("fieldId")
        public var fieldId: [String]?

        public init(startAt: Int64? = nil, maxResults: Int32? = nil, fieldId: [String]? = nil) {
            self.startAt = startAt
            self.maxResults = maxResults
            self.fieldId = fieldId
        }
    }
}

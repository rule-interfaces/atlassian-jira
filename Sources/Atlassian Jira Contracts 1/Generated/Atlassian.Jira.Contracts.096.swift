public import Atlassian_Jira_Types
public import Atlassian_Jira_Types_1
import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension AtlassianJiraContracts1.Fieldconfiguration {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Fields: Fields.Interface, Sendable {
        public protocol Interface {
            func list(id: Int64, _ query: AtlassianJiraContracts1.Fieldconfiguration.Fields.Request.ListQuery) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.FieldConfigurationItemPage
            func update(id: Int64, _ request: AtlassianJiraContracts1.Fieldconfiguration.Fields.Request.Update) async throws(Atlassian.Jira.Failure)
        }
    }
}

extension AtlassianJiraContracts1.Fieldconfiguration.Fields: HTTP.Interface {}

extension AtlassianJiraContracts1.Fieldconfiguration.Fields.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "rest/api/3/fieldconfiguration"
        \.id
        "fields"
        HTTP.Query.form(AtlassianJiraContracts1.Fieldconfiguration.Fields.Request.ListQuery.self)
    }
}

extension AtlassianJiraContracts1.Fieldconfiguration.Fields.Update: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "rest/api/3/fieldconfiguration"
        \.id
        "fields"
        HTTP.Body.json(AtlassianJiraContracts1.Fieldconfiguration.Fields.Request.Update.self)
    }
}

extension AtlassianJiraContracts1.Fieldconfiguration.Fields {
    public enum Request {}
}

extension AtlassianJiraContracts1.Fieldconfiguration.Fields.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("startAt")
        public var startAt: Int64?
        @Named("maxResults")
        public var maxResults: Int32?

        public init(startAt: Int64? = nil, maxResults: Int32? = nil) {
            self.startAt = startAt
            self.maxResults = maxResults
        }
    }
}

extension AtlassianJiraContracts1.Fieldconfiguration.Fields.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("fieldConfigurationItems")
        public var fieldConfigurationItems: [Atlassian.Jira.FieldConfigurationItem]

        public init(fieldConfigurationItems: [Atlassian.Jira.FieldConfigurationItem]) {
            self.fieldConfigurationItems = fieldConfigurationItems
        }
    }
}

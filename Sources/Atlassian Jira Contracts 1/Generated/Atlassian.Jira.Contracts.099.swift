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

extension AtlassianJiraContracts1.Fieldconfigurationscheme {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Mapping: Mapping.Interface, Sendable {
        public protocol Interface {
            var delete: AtlassianJiraContracts1.Fieldconfigurationscheme.Mapping.Delete { get }
            func list(_ query: AtlassianJiraContracts1.Fieldconfigurationscheme.Mapping.Request.ListQuery) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.FieldConfigurationIssueTypeItemPage
            func set(id: Int64, _ request: AtlassianJiraContracts1.Fieldconfigurationscheme.Mapping.Request.Set) async throws(Atlassian.Jira.Failure)
        }
    }
}

extension AtlassianJiraContracts1.Fieldconfigurationscheme.Mapping: HTTP.Interface {}

extension AtlassianJiraContracts1.Fieldconfigurationscheme.Mapping.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "rest/api/3/fieldconfigurationscheme/mapping"
        HTTP.Query.form(AtlassianJiraContracts1.Fieldconfigurationscheme.Mapping.Request.ListQuery.self).minimum(1, "fieldConfigurationSchemeId") { $0.fieldConfigurationSchemeId?.count }
    }
}

extension AtlassianJiraContracts1.Fieldconfigurationscheme.Mapping.Set: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "rest/api/3/fieldconfigurationscheme"
        \.id
        "mapping"
        HTTP.Body.json(AtlassianJiraContracts1.Fieldconfigurationscheme.Mapping.Request.Set.self)
    }
}

extension AtlassianJiraContracts1.Fieldconfigurationscheme.Mapping {
    public enum Request {}
}

extension AtlassianJiraContracts1.Fieldconfigurationscheme.Mapping.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("startAt")
        public var startAt: Int64?
        @Named("maxResults")
        public var maxResults: Int32?
        @Named("fieldConfigurationSchemeId")
        public var fieldConfigurationSchemeId: [Int64]?

        public init(startAt: Int64? = nil, maxResults: Int32? = nil, fieldConfigurationSchemeId: [Int64]? = nil) {
            self.startAt = startAt
            self.maxResults = maxResults
            self.fieldConfigurationSchemeId = fieldConfigurationSchemeId
        }
    }
}

extension AtlassianJiraContracts1.Fieldconfigurationscheme.Mapping.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Set: Hashable, Sendable, JSON.Coded {
        public var mappings: [Atlassian.Jira.FieldConfigurationToIssueTypeMapping]

        public init(mappings: [Atlassian.Jira.FieldConfigurationToIssueTypeMapping]) {
            self.mappings = mappings
        }
    }
}

public import Atlassian_Jira_Types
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

extension AtlassianJiraContracts1.Field {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Option: Option.Interface, Sendable {
        public protocol Interface {
            var suggestions: AtlassianJiraContracts1.Field.Option.Suggestions { get }
            var issue: AtlassianJiraContracts1.Field.Option.Issue { get }
            func list(fieldId: String, _ query: AtlassianJiraContracts1.Field.Option.Request.ListQuery) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.IssueFieldOptionPage
            func create(fieldId: String, _ request: AtlassianJiraContracts1.Field.Option.Request.Create) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.IssueFieldOption
            func get(fieldId: String, optionId: Int64) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.IssueFieldOption
            func update(fieldId: String, optionId: Int64, _ request: AtlassianJiraContracts1.Field.Option.Request.Update) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.IssueFieldOption
            func delete(fieldId: String, optionId: Int64) async throws(Atlassian.Jira.Failure)
        }
    }
}

extension AtlassianJiraContracts1.Field.Option: HTTP.Interface {}

extension AtlassianJiraContracts1.Field.Option.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "rest/api/3/field"
        \.fieldId
        "option"
        HTTP.Query.form(AtlassianJiraContracts1.Field.Option.Request.ListQuery.self)
    }
}

extension AtlassianJiraContracts1.Field.Option.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "rest/api/3/field"
        \.fieldId
        "option"
        HTTP.Body.json(AtlassianJiraContracts1.Field.Option.Request.Create.self)
    }
}

extension AtlassianJiraContracts1.Field.Option.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "rest/api/3/field"
        \.fieldId
        "option"
        \.optionId
    }
}

extension AtlassianJiraContracts1.Field.Option.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "rest/api/3/field"
        \.fieldId
        "option"
        \.optionId
        HTTP.Body.json(AtlassianJiraContracts1.Field.Option.Request.Update.self)
    }
}

extension AtlassianJiraContracts1.Field.Option.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "rest/api/3/field"
        \.fieldId
        "option"
        \.optionId
    }
}

extension AtlassianJiraContracts1.Field.Option {
    public enum Request {}
}

extension AtlassianJiraContracts1.Field.Option.Request {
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

extension AtlassianJiraContracts1.Field.Option.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var value: String
        public var config: Atlassian.Jira.IssueFieldOptionConfiguration?
        public var properties: JSON?
        @JSON_Macros::Rest
        public var additional: [String: JSON]

        public init(value: String, config: Atlassian.Jira.IssueFieldOptionConfiguration? = nil, properties: JSON? = nil, additional: [String: JSON] = [:]) {
            self.value = value
            self.config = config
            self.properties = properties
            self.additional = additional
        }
    }
}

extension AtlassianJiraContracts1.Field.Option.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var id: Int64
        public var value: String
        public var config: Atlassian.Jira.IssueFieldOptionConfiguration?
        public var properties: JSON?

        public init(id: Int64, value: String, config: Atlassian.Jira.IssueFieldOptionConfiguration? = nil, properties: JSON? = nil) {
            self.id = id
            self.value = value
            self.config = config
            self.properties = properties
        }
    }
}

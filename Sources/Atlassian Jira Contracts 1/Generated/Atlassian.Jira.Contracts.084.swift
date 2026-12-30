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

extension AtlassianJiraContracts1.Field.Context {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Option: Option.Interface, Sendable {
        public protocol Interface {
            var move: AtlassianJiraContracts1.Field.Context.Option.Move { get }
            var issue: AtlassianJiraContracts1.Field.Context.Option.Issue { get }
            func list(
                fieldId: String,
                contextId: Int64,
                _ query: AtlassianJiraContracts1.Field.Context.Option.Request.ListQuery
            ) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.CustomFieldContextOptionPage
            func create(
                fieldId: String,
                contextId: Int64,
                _ request: AtlassianJiraContracts1.Field.Context.Option.Request.Create
            ) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.CustomFieldCreatedContextOptionsList
            func update(
                fieldId: String,
                contextId: Int64,
                _ request: AtlassianJiraContracts1.Field.Context.Option.Request.Update
            ) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.CustomFieldUpdatedContextOptionsList
            func delete(fieldId: String, contextId: Int64, optionId: Int64) async throws(Atlassian.Jira.Failure)
        }
    }
}

extension AtlassianJiraContracts1.Field.Context.Option: HTTP.Interface {}

extension AtlassianJiraContracts1.Field.Context.Option.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "rest/api/3/field"
        \.fieldId
        "context"
        \.contextId
        "option"
        HTTP.Query.form(AtlassianJiraContracts1.Field.Context.Option.Request.ListQuery.self)
    }
}

extension AtlassianJiraContracts1.Field.Context.Option.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "rest/api/3/field"
        \.fieldId
        "context"
        \.contextId
        "option"
        HTTP.Body.json(AtlassianJiraContracts1.Field.Context.Option.Request.Create.self)
    }
}

extension AtlassianJiraContracts1.Field.Context.Option.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "rest/api/3/field"
        \.fieldId
        "context"
        \.contextId
        "option"
        HTTP.Body.json(AtlassianJiraContracts1.Field.Context.Option.Request.Update.self)
    }
}

extension AtlassianJiraContracts1.Field.Context.Option.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "rest/api/3/field"
        \.fieldId
        "context"
        \.contextId
        "option"
        \.optionId
    }
}

extension AtlassianJiraContracts1.Field.Context.Option {
    public enum Request {}
}

extension AtlassianJiraContracts1.Field.Context.Option.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("optionId")
        public var optionId: Int64?
        public var query: String?
        @Named("onlyOptions")
        public var onlyOptions: Bool?
        @Named("startAt")
        public var startAt: Int64?
        @Named("maxResults")
        public var maxResults: Int32?

        public init(optionId: Int64? = nil, query: String? = nil, onlyOptions: Bool? = nil, startAt: Int64? = nil, maxResults: Int32? = nil) {
            self.optionId = optionId
            self.query = query
            self.onlyOptions = onlyOptions
            self.startAt = startAt
            self.maxResults = maxResults
        }
    }
}

extension AtlassianJiraContracts1.Field.Context.Option.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var options: [Atlassian.Jira.CustomFieldOptionCreate]?

        public init(options: [Atlassian.Jira.CustomFieldOptionCreate]? = nil) {
            self.options = options
        }
    }
}

extension AtlassianJiraContracts1.Field.Context.Option.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var options: [Atlassian.Jira.CustomFieldOptionUpdate]?

        public init(options: [Atlassian.Jira.CustomFieldOptionUpdate]? = nil) {
            self.options = options
        }
    }
}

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

extension AtlassianJiraContracts4 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct UiModifications: UiModifications.Interface, Sendable {
        public protocol Interface {
            func list(_ query: AtlassianJiraContracts4.UiModifications.Request.ListQuery) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.UiModificationDetailsPage
            func create(_ request: AtlassianJiraContracts4.UiModifications.Request.Create) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.UiModificationIdentifiers
            func update(uiModificationId: String, _ request: AtlassianJiraContracts4.UiModifications.Request.Update) async throws(Atlassian.Jira.Failure)
            func delete(uiModificationId: String) async throws(Atlassian.Jira.Failure)
        }
    }
}

extension AtlassianJiraContracts4.UiModifications: HTTP.Interface {}

extension AtlassianJiraContracts4.UiModifications.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "rest/api/3/uiModifications"
        HTTP.Query.form(AtlassianJiraContracts4.UiModifications.Request.ListQuery.self)
    }
}

extension AtlassianJiraContracts4.UiModifications.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "rest/api/3/uiModifications"
        HTTP.Body.json(AtlassianJiraContracts4.UiModifications.Request.Create.self)
    }
}

extension AtlassianJiraContracts4.UiModifications.Update: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "rest/api/3/uiModifications"
        \.uiModificationId
        HTTP.Body.json(AtlassianJiraContracts4.UiModifications.Request.Update.self)
    }
}

extension AtlassianJiraContracts4.UiModifications.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "rest/api/3/uiModifications"
        \.uiModificationId
    }
}

extension AtlassianJiraContracts4.UiModifications {
    public enum Request {}
}

extension AtlassianJiraContracts4.UiModifications.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("startAt")
        public var startAt: Int64?
        @Named("maxResults")
        public var maxResults: Int32?
        public var expand: String?

        public init(startAt: Int64? = nil, maxResults: Int32? = nil, expand: String? = nil) {
            self.startAt = startAt
            self.maxResults = maxResults
            self.expand = expand
        }
    }
}

extension AtlassianJiraContracts4.UiModifications.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var contexts: [Atlassian.Jira.UiModificationContextDetails]?
        public var data: String?
        public var description: String?

        public init(name: String, contexts: [Atlassian.Jira.UiModificationContextDetails]? = nil, data: String? = nil, description: String? = nil) {
            self.name = name
            self.contexts = contexts
            self.data = data
            self.description = description
        }
    }
}

extension AtlassianJiraContracts4.UiModifications.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var contexts: [Atlassian.Jira.UiModificationContextDetails]?
        public var data: String?
        public var description: String?
        public var name: String?

        public init(contexts: [Atlassian.Jira.UiModificationContextDetails]? = nil, data: String? = nil, description: String? = nil, name: String? = nil) {
            self.contexts = contexts
            self.data = data
            self.description = description
            self.name = name
        }
    }
}

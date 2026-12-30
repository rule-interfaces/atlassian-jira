public import Atlassian_Jira_Types
public import Atlassian_Jira_Types_1
import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension AtlassianJiraContracts3 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Notificationscheme: Notificationscheme.Interface, Sendable {
        public protocol Interface {
            var project: AtlassianJiraContracts3.Notificationscheme.Project { get }
            var notification: AtlassianJiraContracts3.Notificationscheme.Notification { get }
            func list(_ query: AtlassianJiraContracts3.Notificationscheme.Request.ListQuery) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.NotificationSchemePage
            func create(_ request: AtlassianJiraContracts3.Notificationscheme.Request.Create) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.NotificationSchemeId
            func get(notificationSchemeId: String, _ query: AtlassianJiraContracts3.Notificationscheme.Request.GetQuery) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.NotificationScheme
            func update(notificationSchemeId: String, _ request: AtlassianJiraContracts3.Notificationscheme.Request.Update) async throws(Atlassian.Jira.Failure)
            func delete(notificationSchemeId: String) async throws(Atlassian.Jira.Failure)
        }
    }
}

extension AtlassianJiraContracts3.Notificationscheme: HTTP.Interface {}

extension AtlassianJiraContracts3.Notificationscheme.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "rest/api/3/notificationscheme"
        HTTP.Query.form(AtlassianJiraContracts3.Notificationscheme.Request.ListQuery.self)
    }
}

extension AtlassianJiraContracts3.Notificationscheme.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "rest/api/3/notificationscheme"
        HTTP.Body.json(AtlassianJiraContracts3.Notificationscheme.Request.Create.self)
    }
}

extension AtlassianJiraContracts3.Notificationscheme.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("rest/api/3/notificationscheme/project")
        "rest/api/3/notificationscheme"
        \.notificationSchemeId
        HTTP.Query.form(AtlassianJiraContracts3.Notificationscheme.Request.GetQuery.self)
    }
}

extension AtlassianJiraContracts3.Notificationscheme.Update: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "rest/api/3/notificationscheme"
        \.notificationSchemeId
        HTTP.Body.json(AtlassianJiraContracts3.Notificationscheme.Request.Update.self)
    }
}

extension AtlassianJiraContracts3.Notificationscheme.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "rest/api/3/notificationscheme"
        \.notificationSchemeId
    }
}

extension AtlassianJiraContracts3.Notificationscheme {
    public enum Request {}
}

extension AtlassianJiraContracts3.Notificationscheme.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("startAt")
        public var startAt: String?
        @Named("maxResults")
        public var maxResults: String?
        public var id: [String]?
        @Named("projectId")
        public var projectId: [String]?
        @Named("onlyDefault")
        public var onlyDefault: Bool?
        public var expand: String?

        public init(startAt: String? = nil, maxResults: String? = nil, id: [String]? = nil, projectId: [String]? = nil, onlyDefault: Bool? = nil, expand: String? = nil) {
            self.startAt = startAt
            self.maxResults = maxResults
            self.id = id
            self.projectId = projectId
            self.onlyDefault = onlyDefault
            self.expand = expand
        }
    }
}

extension AtlassianJiraContracts3.Notificationscheme.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var description: String?
        @Named("notificationSchemeEvents")
        public var notificationSchemeEvents: [Atlassian.Jira.NotificationSchemeEventDetails]?
        @JSON_Macros::Rest
        public var additional: [String: JSON]

        public init(name: String, description: String? = nil, notificationSchemeEvents: [Atlassian.Jira.NotificationSchemeEventDetails]? = nil, additional: [String: JSON] = [:]) {
            self.name = name
            self.description = description
            self.notificationSchemeEvents = notificationSchemeEvents
            self.additional = additional
        }
    }
}

extension AtlassianJiraContracts3.Notificationscheme.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var expand: String?

        public init(expand: String? = nil) {
            self.expand = expand
        }
    }
}

extension AtlassianJiraContracts3.Notificationscheme.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var description: String?
        public var name: String?
        @JSON_Macros::Rest
        public var additional: [String: JSON]

        public init(description: String? = nil, name: String? = nil, additional: [String: JSON] = [:]) {
            self.description = description
            self.name = name
            self.additional = additional
        }
    }
}

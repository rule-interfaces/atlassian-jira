public import Atlassian_Jira_Types
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON

extension AtlassianJiraContracts3 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Mypreferences: Mypreferences.Interface, Sendable {
        public protocol Interface {
            var locale: AtlassianJiraContracts3.Mypreferences.Locale { get }
            func get(_ query: AtlassianJiraContracts3.Mypreferences.Request.GetQuery) async throws(Atlassian.Jira.Failure) -> String
            func set(_ query: AtlassianJiraContracts3.Mypreferences.Request.SetQuery, _ request: String) async throws(Atlassian.Jira.Failure)
            func delete(_ query: AtlassianJiraContracts3.Mypreferences.Request.DeleteQuery) async throws(Atlassian.Jira.Failure)
        }
    }
}

extension AtlassianJiraContracts3.Mypreferences: HTTP.Interface {}

extension AtlassianJiraContracts3.Mypreferences.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "rest/api/3/mypreferences"
        HTTP.Query.form(AtlassianJiraContracts3.Mypreferences.Request.GetQuery.self)
    }
}

extension AtlassianJiraContracts3.Mypreferences.Set: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "rest/api/3/mypreferences"
        HTTP.Query.form(AtlassianJiraContracts3.Mypreferences.Request.SetQuery.self)
        HTTP.Body.json(String.self)
    }
}

extension AtlassianJiraContracts3.Mypreferences.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "rest/api/3/mypreferences"
        HTTP.Query.form(AtlassianJiraContracts3.Mypreferences.Request.DeleteQuery.self)
    }
}

extension AtlassianJiraContracts3.Mypreferences {
    public enum Request {}
}

extension AtlassianJiraContracts3.Mypreferences.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var key: String

        public init(key: String) {
            self.key = key
        }
    }
}

extension AtlassianJiraContracts3.Mypreferences.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct SetQuery: Hashable, Sendable, Form.Coded {
        public var key: String

        public init(key: String) {
            self.key = key
        }
    }
}

extension AtlassianJiraContracts3.Mypreferences.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var key: String

        public init(key: String) {
            self.key = key
        }
    }
}

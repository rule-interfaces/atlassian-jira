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

extension AtlassianJiraContracts2.Filter {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Favourite: Favourite.Interface, Sendable {
        public protocol Interface {
            func list(_ query: AtlassianJiraContracts2.Filter.Favourite.Request.ListQuery) async throws(Atlassian.Jira.Failure) -> [Atlassian.Jira.Filter]
            func set(id: Int64, _ query: AtlassianJiraContracts2.Filter.Favourite.Request.SetQuery) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.Filter
            func delete(id: Int64, _ query: AtlassianJiraContracts2.Filter.Favourite.Request.DeleteQuery) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.Filter
        }
    }
}

extension AtlassianJiraContracts2.Filter.Favourite: HTTP.Interface {}

extension AtlassianJiraContracts2.Filter.Favourite.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "rest/api/3/filter/favourite"
        HTTP.Query.form(AtlassianJiraContracts2.Filter.Favourite.Request.ListQuery.self)
    }
}

extension AtlassianJiraContracts2.Filter.Favourite.Set: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "rest/api/3/filter"
        \.id
        "favourite"
        HTTP.Query.form(AtlassianJiraContracts2.Filter.Favourite.Request.SetQuery.self)
    }
}

extension AtlassianJiraContracts2.Filter.Favourite.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "rest/api/3/filter"
        \.id
        "favourite"
        HTTP.Query.form(AtlassianJiraContracts2.Filter.Favourite.Request.DeleteQuery.self)
    }
}

extension AtlassianJiraContracts2.Filter.Favourite {
    public enum Request {}
}

extension AtlassianJiraContracts2.Filter.Favourite.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var expand: String?

        public init(expand: String? = nil) {
            self.expand = expand
        }
    }
}

extension AtlassianJiraContracts2.Filter.Favourite.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct SetQuery: Hashable, Sendable, Form.Coded {
        public var expand: String?

        public init(expand: String? = nil) {
            self.expand = expand
        }
    }
}

extension AtlassianJiraContracts2.Filter.Favourite.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var expand: String?

        public init(expand: String? = nil) {
            self.expand = expand
        }
    }
}

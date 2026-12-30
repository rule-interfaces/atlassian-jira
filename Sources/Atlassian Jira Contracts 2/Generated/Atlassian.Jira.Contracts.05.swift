public import Atlassian_Jira_Types
public import Atlassian_Jira_Types_1
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension AtlassianJiraContracts2.Filter {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Columns: Columns.Interface, Sendable {
        public protocol Interface {
            func list(id: Int64) async throws(Atlassian.Jira.Failure) -> [Atlassian.Jira.ColumnItem]
            func set(id: Int64, _ request: AtlassianJiraContracts2.Filter.Columns.Request.Set) async throws(Atlassian.Jira.Failure)
            func delete(id: Int64) async throws(Atlassian.Jira.Failure)
        }
    }
}

extension AtlassianJiraContracts2.Filter.Columns: HTTP.Interface {}

extension AtlassianJiraContracts2.Filter.Columns.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "rest/api/3/filter"
        \.id
        "columns"
    }
}

extension AtlassianJiraContracts2.Filter.Columns.Set: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "rest/api/3/filter"
        \.id
        "columns"
        HTTP.Body.json(AtlassianJiraContracts2.Filter.Columns.Request.Set.self)
    }
}

extension AtlassianJiraContracts2.Filter.Columns.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "rest/api/3/filter"
        \.id
        "columns"
    }
}

extension AtlassianJiraContracts2.Filter.Columns {
    public enum Request {}
}

extension AtlassianJiraContracts2.Filter.Columns.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Set: Hashable, Sendable, JSON.Coded {
        public var columns: [String]?

        public init(columns: [String]? = nil) {
            self.columns = columns
        }
    }
}

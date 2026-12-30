public import Atlassian_Jira_Types
public import Atlassian_Jira_Types_1
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON

extension AtlassianJiraContracts4.Settings {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Columns: Columns.Interface, Sendable {
        public protocol Interface {
            func list() async throws(Atlassian.Jira.Failure) -> [Atlassian.Jira.ColumnItem]
            func set(_ request: AtlassianJiraContracts4.Settings.Columns.Request.Set) async throws(Atlassian.Jira.Failure)
        }
    }
}

extension AtlassianJiraContracts4.Settings.Columns: HTTP.Interface {}

extension AtlassianJiraContracts4.Settings.Columns.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "rest/api/3/settings/columns"
    }
}

extension AtlassianJiraContracts4.Settings.Columns.Set: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "rest/api/3/settings/columns"
        HTTP.Body.form(AtlassianJiraContracts4.Settings.Columns.Request.Set.self)
    }
}

extension AtlassianJiraContracts4.Settings.Columns {
    public enum Request {}
}

extension AtlassianJiraContracts4.Settings.Columns.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Set: Hashable, Sendable, Form.Coded {
        public var columns: [String]?

        public init(columns: [String]? = nil) {
            self.columns = columns
        }
    }
}

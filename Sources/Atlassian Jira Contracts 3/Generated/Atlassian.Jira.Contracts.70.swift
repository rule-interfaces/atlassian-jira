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
import JSON

extension AtlassianJiraContracts3.Projectvalidate {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Key: Key.Interface, Sendable {
        public protocol Interface {
            func get(_ query: AtlassianJiraContracts3.Projectvalidate.Key.Request.GetQuery) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.ErrorCollection
        }
    }
}

extension AtlassianJiraContracts3.Projectvalidate.Key: HTTP.Interface {}

extension AtlassianJiraContracts3.Projectvalidate.Key.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "rest/api/3/projectvalidate/key"
        HTTP.Query.form(AtlassianJiraContracts3.Projectvalidate.Key.Request.GetQuery.self)
    }
}

extension AtlassianJiraContracts3.Projectvalidate.Key {
    public enum Request {}
}

extension AtlassianJiraContracts3.Projectvalidate.Key.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var key: String?

        public init(key: String? = nil) {
            self.key = key
        }
    }
}

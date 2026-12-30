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

extension AtlassianJiraContracts3.Projectvalidate {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ValidProjectKey: ValidProjectKey.Interface, Sendable {
        public protocol Interface {
            func get(_ query: AtlassianJiraContracts3.Projectvalidate.ValidProjectKey.Request.GetQuery) async throws(Atlassian.Jira.Failure) -> String
        }
    }
}

extension AtlassianJiraContracts3.Projectvalidate.ValidProjectKey: HTTP.Interface {}

extension AtlassianJiraContracts3.Projectvalidate.ValidProjectKey.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "rest/api/3/projectvalidate/validProjectKey"
        HTTP.Query.form(AtlassianJiraContracts3.Projectvalidate.ValidProjectKey.Request.GetQuery.self)
    }
}

extension AtlassianJiraContracts3.Projectvalidate.ValidProjectKey {
    public enum Request {}
}

extension AtlassianJiraContracts3.Projectvalidate.ValidProjectKey.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var key: String?

        public init(key: String? = nil) {
            self.key = key
        }
    }
}

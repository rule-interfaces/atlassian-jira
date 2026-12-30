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

extension AtlassianJiraContracts3.Project {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Recent: Recent.Interface, Sendable {
        public protocol Interface {
            func list(_ query: AtlassianJiraContracts3.Project.Recent.Request.ListQuery) async throws(Atlassian.Jira.Failure) -> [Atlassian.Jira.Project]
        }
    }
}

extension AtlassianJiraContracts3.Project.Recent: HTTP.Interface {}

extension AtlassianJiraContracts3.Project.Recent.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "rest/api/3/project/recent"
        HTTP.Query.form(AtlassianJiraContracts3.Project.Recent.Request.ListQuery.self)
    }
}

extension AtlassianJiraContracts3.Project.Recent {
    public enum Request {}
}

extension AtlassianJiraContracts3.Project.Recent.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var expand: String?
        public var properties: [[String: String]]?

        public init(expand: String? = nil, properties: [[String: String]]? = nil) {
            self.expand = expand
            self.properties = properties
        }
    }
}

public import Atlassian_Jira_Types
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

extension AtlassianJiraContracts2.Filter {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct My: My.Interface, Sendable {
        public protocol Interface {
            func list(_ query: AtlassianJiraContracts2.Filter.My.Request.ListQuery) async throws(Atlassian.Jira.Failure) -> [Atlassian.Jira.Filter]
        }
    }
}

extension AtlassianJiraContracts2.Filter.My: HTTP.Interface {}

extension AtlassianJiraContracts2.Filter.My.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "rest/api/3/filter/my"
        HTTP.Query.form(AtlassianJiraContracts2.Filter.My.Request.ListQuery.self)
    }
}

extension AtlassianJiraContracts2.Filter.My {
    public enum Request {}
}

extension AtlassianJiraContracts2.Filter.My.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var expand: String?
        @Named("includeFavourites")
        public var includeFavourites: Bool?

        public init(expand: String? = nil, includeFavourites: Bool? = nil) {
            self.expand = expand
            self.includeFavourites = includeFavourites
        }
    }
}

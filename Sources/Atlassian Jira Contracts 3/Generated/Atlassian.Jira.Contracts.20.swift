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
import JSON

extension AtlassianJiraContracts3.Plans.Plan {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Team: Team.Interface, Sendable {
        public protocol Interface {
            var atlassianValue: AtlassianJiraContracts3.Plans.Plan.Team.AtlassianValue { get }
            var planonly: AtlassianJiraContracts3.Plans.Plan.Team.Planonly { get }
            func list(planId: Int64, _ query: AtlassianJiraContracts3.Plans.Plan.Team.Request.ListQuery) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.TeamCursorPage
        }
    }
}

extension AtlassianJiraContracts3.Plans.Plan.Team: HTTP.Interface {}

extension AtlassianJiraContracts3.Plans.Plan.Team.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "rest/api/3/plans/plan"
        \.planId
        "team"
        HTTP.Query.form(AtlassianJiraContracts3.Plans.Plan.Team.Request.ListQuery.self)
    }
}

extension AtlassianJiraContracts3.Plans.Plan.Team {
    public enum Request {}
}

extension AtlassianJiraContracts3.Plans.Plan.Team.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var cursor: String?
        @Named("maxResults")
        public var maxResults: Int32?

        public init(cursor: String? = nil, maxResults: Int32? = nil) {
            self.cursor = cursor
            self.maxResults = maxResults
        }
    }
}

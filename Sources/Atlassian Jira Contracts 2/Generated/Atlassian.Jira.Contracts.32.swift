public import Atlassian_Jira_Types
public import Atlassian_Jira_Types_1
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

extension AtlassianJiraContracts2.Issue.Limit {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Report: Report.Interface, Sendable {
        public protocol Interface {
            func get(_ query: AtlassianJiraContracts2.Issue.Limit.Report.Request.GetQuery) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.IssueLimitReportResponse
        }
    }
}

extension AtlassianJiraContracts2.Issue.Limit.Report: HTTP.Interface {}

extension AtlassianJiraContracts2.Issue.Limit.Report.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "rest/api/3/issue/limit/report"
        HTTP.Query.form(AtlassianJiraContracts2.Issue.Limit.Report.Request.GetQuery.self)
    }
}

extension AtlassianJiraContracts2.Issue.Limit.Report {
    public enum Request {}
}

extension AtlassianJiraContracts2.Issue.Limit.Report.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("isReturningKeys")
        public var isReturningKeys: Bool?

        public init(isReturningKeys: Bool? = nil) {
            self.isReturningKeys = isReturningKeys
        }
    }
}

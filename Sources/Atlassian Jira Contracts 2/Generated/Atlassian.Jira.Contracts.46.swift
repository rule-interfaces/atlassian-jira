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

extension AtlassianJiraContracts2.Issue {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Editmeta: Editmeta.Interface, Sendable {
        public protocol Interface {
            func get(issueIdOrKey: String, _ query: AtlassianJiraContracts2.Issue.Editmeta.Request.GetQuery) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.IssueUpdateMetadata
        }
    }
}

extension AtlassianJiraContracts2.Issue.Editmeta: HTTP.Interface {}

extension AtlassianJiraContracts2.Issue.Editmeta.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "rest/api/3/issue"
        \.issueIdOrKey
        "editmeta"
        HTTP.Query.form(AtlassianJiraContracts2.Issue.Editmeta.Request.GetQuery.self)
    }
}

extension AtlassianJiraContracts2.Issue.Editmeta {
    public enum Request {}
}

extension AtlassianJiraContracts2.Issue.Editmeta.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("overrideScreenSecurity")
        public var overrideScreenSecurity: Bool?
        @Named("overrideEditableFlag")
        public var overrideEditableFlag: Bool?

        public init(overrideScreenSecurity: Bool? = nil, overrideEditableFlag: Bool? = nil) {
            self.overrideScreenSecurity = overrideScreenSecurity
            self.overrideEditableFlag = overrideEditableFlag
        }
    }
}

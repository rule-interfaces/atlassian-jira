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
    public struct Picker: Picker.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(_ query: AtlassianJiraContracts2.Issue.Picker.RequestValues.CallAsFunctionQuery) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.IssuePickerSuggestions
        }
    }
}

extension AtlassianJiraContracts2.Issue.Picker: HTTP.Interface {}

extension AtlassianJiraContracts2.Issue.Picker.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "rest/api/3/issue/picker"
        HTTP.Query.form(AtlassianJiraContracts2.Issue.Picker.RequestValues.CallAsFunctionQuery.self)
    }
}

extension AtlassianJiraContracts2.Issue.Picker {
    public enum RequestValues {}
}

extension AtlassianJiraContracts2.Issue.Picker.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct CallAsFunctionQuery: Hashable, Sendable, Form.Coded {
        public var query: String?
        @Named("currentJQL")
        public var currentJql: String?
        @Named("currentIssueKey")
        public var currentIssueKey: String?
        @Named("currentProjectId")
        public var currentProjectId: String?
        @Named("showSubTasks")
        public var showSubTasks: Bool?
        @Named("showSubTaskParent")
        public var showSubTaskParent: Bool?

        public init(query: String? = nil, currentJql: String? = nil, currentIssueKey: String? = nil, currentProjectId: String? = nil, showSubTasks: Bool? = nil, showSubTaskParent: Bool? = nil) {
            self.query = query
            self.currentJql = currentJql
            self.currentIssueKey = currentIssueKey
            self.currentProjectId = currentProjectId
            self.showSubTasks = showSubTasks
            self.showSubTaskParent = showSubTaskParent
        }
    }
}

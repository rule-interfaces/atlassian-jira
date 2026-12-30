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

extension AtlassianJiraContracts2.Jql.Autocompletedata {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Suggestions: Suggestions.Interface, Sendable {
        public protocol Interface {
            func get(_ query: AtlassianJiraContracts2.Jql.Autocompletedata.Suggestions.Request.GetQuery) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.AutoCompleteSuggestions
        }
    }
}

extension AtlassianJiraContracts2.Jql.Autocompletedata.Suggestions: HTTP.Interface {}

extension AtlassianJiraContracts2.Jql.Autocompletedata.Suggestions.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "rest/api/3/jql/autocompletedata/suggestions"
        HTTP.Query.form(AtlassianJiraContracts2.Jql.Autocompletedata.Suggestions.Request.GetQuery.self)
    }
}

extension AtlassianJiraContracts2.Jql.Autocompletedata.Suggestions {
    public enum Request {}
}

extension AtlassianJiraContracts2.Jql.Autocompletedata.Suggestions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("fieldName")
        public var fieldName: String?
        @Named("fieldValue")
        public var fieldValue: String?
        @Named("predicateName")
        public var predicateName: String?
        @Named("predicateValue")
        public var predicateValue: String?
        @Named("maxResults")
        public var maxResults: Int32?

        public init(fieldName: String? = nil, fieldValue: String? = nil, predicateName: String? = nil, predicateValue: String? = nil, maxResults: Int32? = nil) {
            self.fieldName = fieldName
            self.fieldValue = fieldValue
            self.predicateName = predicateName
            self.predicateValue = predicateValue
            self.maxResults = maxResults
        }
    }
}

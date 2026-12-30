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

extension AtlassianJiraContracts2.Groups {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Picker: Picker.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(_ query: AtlassianJiraContracts2.Groups.Picker.RequestValues.CallAsFunctionQuery) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.FoundGroups
        }
    }
}

extension AtlassianJiraContracts2.Groups.Picker: HTTP.Interface {}

extension AtlassianJiraContracts2.Groups.Picker.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "rest/api/3/groups/picker"
        HTTP.Query.form(AtlassianJiraContracts2.Groups.Picker.RequestValues.CallAsFunctionQuery.self)
    }
}

extension AtlassianJiraContracts2.Groups.Picker {
    public enum RequestValues {}
}

extension AtlassianJiraContracts2.Groups.Picker.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct CallAsFunctionQuery: Hashable, Sendable, Form.Coded {
        @Named("accountId")
        public var accountId: String?
        public var query: String?
        public var exclude: [String]?
        @Named("excludeId")
        public var excludeId: [String]?
        @Named("maxResults")
        public var maxResults: Int32?
        @Named("caseInsensitive")
        public var caseInsensitive: Bool?
        @Named("userName")
        public var userName: String?

        public init(
            accountId: String? = nil,
            query: String? = nil,
            exclude: [String]? = nil,
            excludeId: [String]? = nil,
            maxResults: Int32? = nil,
            caseInsensitive: Bool? = nil,
            userName: String? = nil
        ) {
            self.accountId = accountId
            self.query = query
            self.exclude = exclude
            self.excludeId = excludeId
            self.maxResults = maxResults
            self.caseInsensitive = caseInsensitive
            self.userName = userName
        }
    }
}

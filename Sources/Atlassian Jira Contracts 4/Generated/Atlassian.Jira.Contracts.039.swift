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

extension AtlassianJiraContracts4.User {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Picker: Picker.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(_ query: AtlassianJiraContracts4.User.Picker.RequestValues.CallAsFunctionQuery) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.FoundUsers
        }
    }
}

extension AtlassianJiraContracts4.User.Picker: HTTP.Interface {}

extension AtlassianJiraContracts4.User.Picker.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "rest/api/3/user/picker"
        HTTP.Query.form(AtlassianJiraContracts4.User.Picker.RequestValues.CallAsFunctionQuery.self)
    }
}

extension AtlassianJiraContracts4.User.Picker {
    public enum RequestValues {}
}

extension AtlassianJiraContracts4.User.Picker.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct CallAsFunctionQuery: Hashable, Sendable, Form.Coded {
        public var query: String
        @Named("maxResults")
        public var maxResults: Int32?
        @Named("showAvatar")
        public var showAvatar: Bool?
        public var exclude: [String]?
        @Named("excludeAccountIds")
        public var excludeAccountIds: [String]?
        @Named("avatarSize")
        public var avatarSize: String?
        @Named("excludeConnectUsers")
        public var excludeConnectUsers: Bool?

        public init(
            query: String,
            maxResults: Int32? = nil,
            showAvatar: Bool? = nil,
            exclude: [String]? = nil,
            excludeAccountIds: [String]? = nil,
            avatarSize: String? = nil,
            excludeConnectUsers: Bool? = nil
        ) {
            self.query = query
            self.maxResults = maxResults
            self.showAvatar = showAvatar
            self.exclude = exclude
            self.excludeAccountIds = excludeAccountIds
            self.avatarSize = avatarSize
            self.excludeConnectUsers = excludeConnectUsers
        }
    }
}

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

extension AtlassianJiraContracts4.User.Assignable {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Search: Search.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(_ query: AtlassianJiraContracts4.User.Assignable.Search.RequestValues.CallAsFunctionQuery) async throws(Atlassian.Jira.Failure) -> [Atlassian.Jira.User]
        }
    }
}

extension AtlassianJiraContracts4.User.Assignable.Search: HTTP.Interface {}

extension AtlassianJiraContracts4.User.Assignable.Search.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "rest/api/3/user/assignable/search"
        HTTP.Query.form(AtlassianJiraContracts4.User.Assignable.Search.RequestValues.CallAsFunctionQuery.self)
    }
}

extension AtlassianJiraContracts4.User.Assignable.Search {
    public enum RequestValues {}
}

extension AtlassianJiraContracts4.User.Assignable.Search.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct CallAsFunctionQuery: Hashable, Sendable, Form.Coded {
        public var query: String?
        @Named("sessionId")
        public var sessionId: String?
        public var username: String?
        @Named("accountId")
        public var accountId: String?
        public var project: String?
        @Named("issueKey")
        public var issueKey: String?
        @Named("issueId")
        public var issueId: String?
        @Named("startAt")
        public var startAt: Int32?
        @Named("maxResults")
        public var maxResults: Int32?
        @Named("actionDescriptorId")
        public var actionDescriptorId: Int32?
        public var recommend: Bool?
        @Named("accountType")
        public var accountType: [String]?
        @Named("appType")
        public var appType: [String]?

        public init(
            query: String? = nil,
            sessionId: String? = nil,
            username: String? = nil,
            accountId: String? = nil,
            project: String? = nil,
            issueKey: String? = nil,
            issueId: String? = nil,
            startAt: Int32? = nil,
            maxResults: Int32? = nil,
            actionDescriptorId: Int32? = nil,
            recommend: Bool? = nil,
            accountType: [String]? = nil,
            appType: [String]? = nil
        ) {
            self.query = query
            self.sessionId = sessionId
            self.username = username
            self.accountId = accountId
            self.project = project
            self.issueKey = issueKey
            self.issueId = issueId
            self.startAt = startAt
            self.maxResults = maxResults
            self.actionDescriptorId = actionDescriptorId
            self.recommend = recommend
            self.accountType = accountType
            self.appType = appType
        }
    }
}

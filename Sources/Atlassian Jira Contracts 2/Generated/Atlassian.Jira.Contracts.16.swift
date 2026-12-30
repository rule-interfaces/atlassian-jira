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

extension AtlassianJiraContracts2.Group {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Member: Member.Interface, Sendable {
        public protocol Interface {
            func list(_ query: AtlassianJiraContracts2.Group.Member.Request.ListQuery) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.UserDetailsPage
        }
    }
}

extension AtlassianJiraContracts2.Group.Member: HTTP.Interface {}

extension AtlassianJiraContracts2.Group.Member.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "rest/api/3/group/member"
        HTTP.Query.form(AtlassianJiraContracts2.Group.Member.Request.ListQuery.self)
    }
}

extension AtlassianJiraContracts2.Group.Member {
    public enum Request {}
}

extension AtlassianJiraContracts2.Group.Member.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var groupname: String?
        @Named("groupId")
        public var groupId: String?
        @Named("includeInactiveUsers")
        public var includeInactiveUsers: Bool?
        @Named("startAt")
        public var startAt: Int64?
        @Named("maxResults")
        public var maxResults: Int32?

        public init(groupname: String? = nil, groupId: String? = nil, includeInactiveUsers: Bool? = nil, startAt: Int64? = nil, maxResults: Int32? = nil) {
            self.groupname = groupname
            self.groupId = groupId
            self.includeInactiveUsers = includeInactiveUsers
            self.startAt = startAt
            self.maxResults = maxResults
        }
    }
}

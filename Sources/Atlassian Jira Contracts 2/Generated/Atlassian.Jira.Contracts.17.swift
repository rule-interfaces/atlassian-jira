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
public import JSON_Macros

extension AtlassianJiraContracts2.Group {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct User: User.Interface, Sendable {
        public protocol Interface {
            func add(
                _ query: AtlassianJiraContracts2.Group.User.Request.AddQuery,
                _ request: AtlassianJiraContracts2.Group.User.Request.Add
            ) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.Group
            func delete(_ query: AtlassianJiraContracts2.Group.User.Request.DeleteQuery) async throws(Atlassian.Jira.Failure)
        }
    }
}

extension AtlassianJiraContracts2.Group.User: HTTP.Interface {}

extension AtlassianJiraContracts2.Group.User.Add: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "rest/api/3/group/user"
        HTTP.Query.form(AtlassianJiraContracts2.Group.User.Request.AddQuery.self)
        HTTP.Body.json(AtlassianJiraContracts2.Group.User.Request.Add.self)
    }
}

extension AtlassianJiraContracts2.Group.User.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "rest/api/3/group/user"
        HTTP.Query.form(AtlassianJiraContracts2.Group.User.Request.DeleteQuery.self)
    }
}

extension AtlassianJiraContracts2.Group.User {
    public enum Request {}
}

extension AtlassianJiraContracts2.Group.User.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct AddQuery: Hashable, Sendable, Form.Coded {
        public var groupname: String?
        @Named("groupId")
        public var groupId: String?

        public init(groupname: String? = nil, groupId: String? = nil) {
            self.groupname = groupname
            self.groupId = groupId
        }
    }
}

extension AtlassianJiraContracts2.Group.User.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Add: Hashable, Sendable, JSON.Coded {
        @Named("accountId")
        public var accountId: String?
        public var name: String?
        @JSON_Macros::Rest
        public var additional: [String: JSON]

        public init(accountId: String? = nil, name: String? = nil, additional: [String: JSON] = [:]) {
            self.accountId = accountId
            self.name = name
            self.additional = additional
        }
    }
}

extension AtlassianJiraContracts2.Group.User.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        @Named("accountId")
        public var accountId: String
        public var groupname: String?
        @Named("groupId")
        public var groupId: String?
        public var username: String?

        public init(accountId: String, groupname: String? = nil, groupId: String? = nil, username: String? = nil) {
            self.accountId = accountId
            self.groupname = groupname
            self.groupId = groupId
            self.username = username
        }
    }
}

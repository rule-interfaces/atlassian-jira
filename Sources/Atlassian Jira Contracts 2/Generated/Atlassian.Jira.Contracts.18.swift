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

extension AtlassianJiraContracts2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Group: Group.Interface, Sendable {
        public protocol Interface {
            var bulk: AtlassianJiraContracts2.Group.Bulk { get }
            var member: AtlassianJiraContracts2.Group.Member { get }
            var user: AtlassianJiraContracts2.Group.User { get }
            func get(_ query: AtlassianJiraContracts2.Group.Request.GetQuery) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.Group
            func create(_ request: AtlassianJiraContracts2.Group.Request.Create) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.Group
            func delete(_ query: AtlassianJiraContracts2.Group.Request.DeleteQuery) async throws(Atlassian.Jira.Failure)
        }
    }
}

extension AtlassianJiraContracts2.Group: HTTP.Interface {}

extension AtlassianJiraContracts2.Group.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "rest/api/3/group"
        HTTP.Query.form(AtlassianJiraContracts2.Group.Request.GetQuery.self)
    }
}

extension AtlassianJiraContracts2.Group.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "rest/api/3/group"
        HTTP.Body.json(AtlassianJiraContracts2.Group.Request.Create.self)
    }
}

extension AtlassianJiraContracts2.Group.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "rest/api/3/group"
        HTTP.Query.form(AtlassianJiraContracts2.Group.Request.DeleteQuery.self)
    }
}

extension AtlassianJiraContracts2.Group {
    public enum Request {}
}

extension AtlassianJiraContracts2.Group.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var groupname: String?
        @Named("groupId")
        public var groupId: String?
        public var expand: String?

        public init(groupname: String? = nil, groupId: String? = nil, expand: String? = nil) {
            self.groupname = groupname
            self.groupId = groupId
            self.expand = expand
        }
    }
}

extension AtlassianJiraContracts2.Group.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        @JSON_Macros::Rest
        public var additional: [String: JSON]

        public init(name: String, additional: [String: JSON] = [:]) {
            self.name = name
            self.additional = additional
        }
    }
}

extension AtlassianJiraContracts2.Group.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var groupname: String?
        @Named("groupId")
        public var groupId: String?
        @Named("swapGroup")
        public var swapGroup: String?
        @Named("swapGroupId")
        public var swapGroupId: String?

        public init(groupname: String? = nil, groupId: String? = nil, swapGroup: String? = nil, swapGroupId: String? = nil) {
            self.groupname = groupname
            self.groupId = groupId
            self.swapGroup = swapGroup
            self.swapGroupId = swapGroupId
        }
    }
}

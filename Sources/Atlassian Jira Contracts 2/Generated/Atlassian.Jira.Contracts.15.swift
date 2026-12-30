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
    public struct Bulk: Bulk.Interface, Sendable {
        public protocol Interface {
            func list(_ query: AtlassianJiraContracts2.Group.Bulk.Request.ListQuery) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.GroupDetailsPage
        }
    }
}

extension AtlassianJiraContracts2.Group.Bulk: HTTP.Interface {}

extension AtlassianJiraContracts2.Group.Bulk.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "rest/api/3/group/bulk"
        HTTP.Query.form(AtlassianJiraContracts2.Group.Bulk.Request.ListQuery.self)
    }
}

extension AtlassianJiraContracts2.Group.Bulk {
    public enum Request {}
}

extension AtlassianJiraContracts2.Group.Bulk.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("startAt")
        public var startAt: Int64?
        @Named("maxResults")
        public var maxResults: Int32?
        @Named("groupId")
        public var groupId: [String]?
        @Named("groupName")
        public var groupName: [String]?
        @Named("accessType")
        public var accessType: String?
        @Named("applicationKey")
        public var applicationKey: String?

        public init(startAt: Int64? = nil, maxResults: Int32? = nil, groupId: [String]? = nil, groupName: [String]? = nil, accessType: String? = nil, applicationKey: String? = nil) {
            self.startAt = startAt
            self.maxResults = maxResults
            self.groupId = groupId
            self.groupName = groupName
            self.accessType = accessType
            self.applicationKey = applicationKey
        }
    }
}

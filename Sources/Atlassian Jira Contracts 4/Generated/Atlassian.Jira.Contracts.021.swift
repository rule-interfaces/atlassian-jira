public import Atlassian_Jira_Types
public import Atlassian_Jira_Types_1
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension AtlassianJiraContracts4.UniversalAvatar.TypeValue {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Owner: Owner.Interface, Sendable {
        public protocol Interface {
            var avatar: AtlassianJiraContracts4.UniversalAvatar.TypeValue.Owner.Avatar { get }
            func get(type: String, entityId: String) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.Avatars
            func create(
                type: String,
                entityId: String,
                _ query: AtlassianJiraContracts4.UniversalAvatar.TypeValue.Owner.Request.CreateQuery,
                _ request: HTTP.Body.Media
            ) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.Avatar
        }
    }
}

extension AtlassianJiraContracts4.UniversalAvatar.TypeValue.Owner: HTTP.Interface {}

extension AtlassianJiraContracts4.UniversalAvatar.TypeValue.Owner.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "rest/api/3/universal_avatar/type"
        \.type
        "owner"
        \.entityId
    }
}

extension AtlassianJiraContracts4.UniversalAvatar.TypeValue.Owner.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "rest/api/3/universal_avatar/type"
        \.type
        "owner"
        \.entityId
        HTTP.Query.form(AtlassianJiraContracts4.UniversalAvatar.TypeValue.Owner.Request.CreateQuery.self)
        HTTP.Body.Media.Coder()
    }
}

extension AtlassianJiraContracts4.UniversalAvatar.TypeValue.Owner {
    public enum Request {}
}

extension AtlassianJiraContracts4.UniversalAvatar.TypeValue.Owner.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var size: Int32
        public var x: Int32?
        public var y: Int32?

        public init(size: Int32, x: Int32? = nil, y: Int32? = nil) {
            self.size = size
            self.x = x
            self.y = y
        }
    }
}

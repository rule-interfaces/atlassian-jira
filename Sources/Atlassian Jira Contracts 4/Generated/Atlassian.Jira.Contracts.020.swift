public import Atlassian_Jira_Types
public import HTTP
public import HTTP_Router_Interface
import IETF_RFC_9110
public import Interface

extension AtlassianJiraContracts4.UniversalAvatar.TypeValue.Owner {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Avatar: Avatar.Interface, Sendable {
        public protocol Interface {
            func delete(type: String, entityId: String, id: Int64) async throws(Atlassian.Jira.Failure)
        }
    }
}

extension AtlassianJiraContracts4.UniversalAvatar.TypeValue.Owner.Avatar: HTTP.Interface {}

extension AtlassianJiraContracts4.UniversalAvatar.TypeValue.Owner.Avatar.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "rest/api/3/universal_avatar/type"
        \.type
        "owner"
        \.entityId
        "avatar"
        \.id
    }
}

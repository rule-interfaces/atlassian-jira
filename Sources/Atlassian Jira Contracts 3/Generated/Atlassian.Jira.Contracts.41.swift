public import Atlassian_Jira_Types
public import Coder
import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
import HTTP_Router_JSON
public import IETF_RFC_3986
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension AtlassianJiraContracts3.Project {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Avatar: Avatar.Interface, Sendable {
        public protocol Interface {
            func update(projectIdOrKey: String, _ request: AtlassianJiraContracts3.Project.Avatar.Request.Update) async throws(Atlassian.Jira.Failure)
            func delete(projectIdOrKey: String, id: Int64) async throws(Atlassian.Jira.Failure)
        }
    }
}

extension AtlassianJiraContracts3.Project.Avatar: HTTP.Interface {}

extension AtlassianJiraContracts3.Project.Avatar.Update: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "rest/api/3/project"
        \.projectIdOrKey
        "avatar"
        HTTP.Body.json(AtlassianJiraContracts3.Project.Avatar.Request.Update.self)
    }
}

extension AtlassianJiraContracts3.Project.Avatar.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "rest/api/3/project"
        \.projectIdOrKey
        "avatar"
        \.id
    }
}

extension AtlassianJiraContracts3.Project.Avatar {
    public enum Request {}
}

extension AtlassianJiraContracts3.Project.Avatar.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var id: String
        @Named("fileName")
        public var fileName: String?
        @Named("isDeletable")
        public var isDeletable: Bool?
        @Named("isSelected")
        public var isSelected: Bool?
        @Named("isSystemAvatar")
        public var isSystemAvatar: Bool?
        public var owner: String?
        public var urls: [String: Coder::Coder.Text<IETF.RFC.`3986`.URI>]?
        @JSON_Macros::Rest
        public var additional: [String: JSON]

        public init(
            id: String,
            fileName: String? = nil,
            isDeletable: Bool? = nil,
            isSelected: Bool? = nil,
            isSystemAvatar: Bool? = nil,
            owner: String? = nil,
            urls: [String: Coder::Coder.Text<IETF.RFC.`3986`.URI>]? = nil,
            additional: [String: JSON] = [:]
        ) {
            self.id = id
            self.fileName = fileName
            self.isDeletable = isDeletable
            self.isSelected = isSelected
            self.isSystemAvatar = isSystemAvatar
            self.owner = owner
            self.urls = urls
            self.additional = additional
        }
    }
}

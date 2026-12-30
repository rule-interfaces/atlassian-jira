public import Atlassian_Jira_Types
public import Atlassian_Jira_Types_1
public import Coder
import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3986
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension AtlassianJiraContracts4.Version {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Relatedwork: Relatedwork.Interface, Sendable {
        public protocol Interface {
            func delete(versionId: String, relatedWorkId: String) async throws(Atlassian.Jira.Failure)
            func list(versionId: String) async throws(Atlassian.Jira.Failure) -> [Atlassian.Jira.VersionRelatedWork]
            func create(versionId: String, _ request: AtlassianJiraContracts4.Version.Relatedwork.Request.Create) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.VersionRelatedWork
            func update(versionId: String, _ request: AtlassianJiraContracts4.Version.Relatedwork.Request.Update) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.VersionRelatedWork
        }
    }
}

extension AtlassianJiraContracts4.Version.Relatedwork: HTTP.Interface {}

extension AtlassianJiraContracts4.Version.Relatedwork.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "rest/api/3/version"
        \.versionId
        "relatedwork"
        \.relatedWorkId
    }
}

extension AtlassianJiraContracts4.Version.Relatedwork.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "rest/api/3/version"
        \.versionId
        "relatedwork"
    }
}

extension AtlassianJiraContracts4.Version.Relatedwork.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "rest/api/3/version"
        \.versionId
        "relatedwork"
        HTTP.Body.json(AtlassianJiraContracts4.Version.Relatedwork.Request.Create.self)
    }
}

extension AtlassianJiraContracts4.Version.Relatedwork.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "rest/api/3/version"
        \.versionId
        "relatedwork"
        HTTP.Body.json(AtlassianJiraContracts4.Version.Relatedwork.Request.Update.self)
    }
}

extension AtlassianJiraContracts4.Version.Relatedwork {
    public enum Request {}
}

extension AtlassianJiraContracts4.Version.Relatedwork.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var category: String
        @Named("issueId")
        public var issueId: Int64?
        @Named("relatedWorkId")
        public var relatedWorkId: String?
        public var title: String?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(category: String, issueId: Int64? = nil, relatedWorkId: String? = nil, title: String? = nil, url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil) {
            self.category = category
            self.issueId = issueId
            self.relatedWorkId = relatedWorkId
            self.title = title
            self.url = url
        }
    }
}

extension AtlassianJiraContracts4.Version.Relatedwork.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var category: String
        @Named("issueId")
        public var issueId: Int64?
        @Named("relatedWorkId")
        public var relatedWorkId: String?
        public var title: String?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(category: String, issueId: Int64? = nil, relatedWorkId: String? = nil, title: String? = nil, url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil) {
            self.category = category
            self.issueId = issueId
            self.relatedWorkId = relatedWorkId
            self.title = title
            self.url = url
        }
    }
}

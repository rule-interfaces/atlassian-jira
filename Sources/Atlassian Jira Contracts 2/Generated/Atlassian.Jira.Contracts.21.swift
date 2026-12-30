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

extension AtlassianJiraContracts2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Groupuserpicker: Groupuserpicker.Interface, Sendable {
        public protocol Interface {
            func get(_ query: AtlassianJiraContracts2.Groupuserpicker.Request.GetQuery) async throws(Atlassian.Jira.Failure) -> Atlassian.Jira.FoundUsersAndGroups
        }
    }
}

extension AtlassianJiraContracts2.Groupuserpicker: HTTP.Interface {}

extension AtlassianJiraContracts2.Groupuserpicker.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "rest/api/3/groupuserpicker"
        HTTP.Query.form(AtlassianJiraContracts2.Groupuserpicker.Request.GetQuery.self)
    }
}

extension AtlassianJiraContracts2.Groupuserpicker {
    public enum Request {}
}

extension AtlassianJiraContracts2.Groupuserpicker.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var query: String
        @Named("maxResults")
        public var maxResults: Int32?
        @Named("showAvatar")
        public var showAvatar: Bool?
        @Named("fieldId")
        public var fieldId: String?
        @Named("projectId")
        public var projectId: [String]?
        @Named("issueTypeId")
        public var issueTypeId: [String]?
        @Named("avatarSize")
        public var avatarSize: AtlassianJiraContracts2.Groupuserpicker.Request.GetQuery.AvatarSize?
        @Named("caseInsensitive")
        public var caseInsensitive: Bool?
        @Named("excludeConnectAddons")
        public var excludeConnectAddons: Bool?
        @Named("includeAiAgents")
        public var includeAiAgents: Bool?

        public init(
            query: String,
            maxResults: Int32? = nil,
            showAvatar: Bool? = nil,
            fieldId: String? = nil,
            projectId: [String]? = nil,
            issueTypeId: [String]? = nil,
            avatarSize: AtlassianJiraContracts2.Groupuserpicker.Request.GetQuery.AvatarSize? = nil,
            caseInsensitive: Bool? = nil,
            excludeConnectAddons: Bool? = nil,
            includeAiAgents: Bool? = nil
        ) {
            self.query = query
            self.maxResults = maxResults
            self.showAvatar = showAvatar
            self.fieldId = fieldId
            self.projectId = projectId
            self.issueTypeId = issueTypeId
            self.avatarSize = avatarSize
            self.caseInsensitive = caseInsensitive
            self.excludeConnectAddons = excludeConnectAddons
            self.includeAiAgents = includeAiAgents
        }
    }
}

extension AtlassianJiraContracts2.Groupuserpicker.Request.GetQuery.AvatarSize {
    public var description: String { rawValue }
}

extension AtlassianJiraContracts2.Groupuserpicker.Request.GetQuery {
    public enum AvatarSize: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case xsmall
        case xsmall2X = "xsmall@2x"
        case xsmall3X = "xsmall@3x"
        case small
        case small2X = "small@2x"
        case small3X = "small@3x"
        case medium
        case medium2X = "medium@2x"
        case medium3X = "medium@3x"
        case large
        case large2X = "large@2x"
        case large3X = "large@3x"
        case xlarge
        case xlarge2X = "xlarge@2x"
        case xlarge3X = "xlarge@3x"
        case xxlarge
        case xxlarge2X = "xxlarge@2x"
        case xxlarge3X = "xxlarge@3x"
        case xxxlarge
        case xxxlarge2X = "xxxlarge@2x"
        case xxxlarge3X = "xxxlarge@3x"
    }
}

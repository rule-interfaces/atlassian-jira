public import Atlassian_Jira_Types_1
public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Comment: Hashable, Sendable, JSON.Coded {
        public var author: Atlassian.Jira.UserDetails?
        public var body: JSON?
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var id: String?
        @Named("jsdAuthorCanSeeRequest")
        public var jsdAuthorCanSeeRequest: Bool?
        @Named("jsdPublic")
        public var jsdPublic: Bool?
        public var properties: [Atlassian.Jira.EntityProperty]?
        @Named("renderedBody")
        public var renderedBody: String?
        public var `self`: String?
        @Named("updateAuthor")
        public var updateAuthor: Atlassian.Jira.UserDetails?
        public var updated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var visibility: Atlassian.Jira.Visibility?
        @JSON_Macros::Rest
        public var additional: [String: JSON]

        @inline(never)
        public init(
            author: Atlassian.Jira.UserDetails? = nil,
            body: JSON? = nil,
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            id: String? = nil,
            jsdAuthorCanSeeRequest: Bool? = nil,
            jsdPublic: Bool? = nil,
            properties: [Atlassian.Jira.EntityProperty]? = nil,
            renderedBody: String? = nil,
            self _self: String? = nil,
            updateAuthor: Atlassian.Jira.UserDetails? = nil,
            updated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            visibility: Atlassian.Jira.Visibility? = nil,
            additional: [String: JSON] = [:]
        ) {
            self.author = author
            self.body = body
            self.created = created
            self.id = id
            self.jsdAuthorCanSeeRequest = jsdAuthorCanSeeRequest
            self.jsdPublic = jsdPublic
            self.properties = properties
            self.renderedBody = renderedBody
            self.`self` = _self
            self.updateAuthor = updateAuthor
            self.updated = updated
            self.visibility = visibility
            self.additional = additional
        }
    }
}

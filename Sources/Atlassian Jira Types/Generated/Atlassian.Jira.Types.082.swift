public import Atlassian_Jira_Types_1
public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Worklog: Hashable, Sendable, JSON.Coded {
        public var author: Atlassian.Jira.UserDetails?
        public var comment: JSON?
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var id: String?
        @Named("issueId")
        public var issueId: String?
        public var properties: [Atlassian.Jira.EntityProperty]?
        public var `self`: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var started: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("timeSpent")
        public var timeSpent: String?
        @Named("timeSpentSeconds")
        public var timeSpentSeconds: Int64?
        @Named("updateAuthor")
        public var updateAuthor: Atlassian.Jira.UserDetails?
        public var updated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var visibility: Atlassian.Jira.Visibility?
        @JSON_Macros::Rest
        public var additional: [String: JSON]

        @inline(never)
        public init(
            author: Atlassian.Jira.UserDetails? = nil,
            comment: JSON? = nil,
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            id: String? = nil,
            issueId: String? = nil,
            properties: [Atlassian.Jira.EntityProperty]? = nil,
            self _self: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            started: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            timeSpent: String? = nil,
            timeSpentSeconds: Int64? = nil,
            updateAuthor: Atlassian.Jira.UserDetails? = nil,
            updated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            visibility: Atlassian.Jira.Visibility? = nil,
            additional: [String: JSON] = [:]
        ) {
            self.author = author
            self.comment = comment
            self.created = created
            self.id = id
            self.issueId = issueId
            self.properties = properties
            self.`self` = _self
            self.started = started
            self.timeSpent = timeSpent
            self.timeSpentSeconds = timeSpentSeconds
            self.updateAuthor = updateAuthor
            self.updated = updated
            self.visibility = visibility
            self.additional = additional
        }
    }
}

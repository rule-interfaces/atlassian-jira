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
    public struct Version: Hashable, Sendable, JSON.Coded {
        public var approvers: [Atlassian.Jira.VersionApprover]?
        public var archived: Bool?
        public var description: String?
        public var driver: String?
        public var expand: String?
        public var id: String?
        @Named("issuesStatusForFixVersion")
        public var issuesStatusForFixVersion: Atlassian.Jira.VersionIssuesStatus?
        @Named("moveUnfixedIssuesTo")
        public var moveUnfixedIssuesTo: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var name: String?
        public var operations: [Atlassian.Jira.SimpleLink]?
        public var overdue: Bool?
        public var project: String?
        @Named("projectId")
        public var projectId: Int64?
        @Named("releaseDate")
        public var releaseDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        public var released: Bool?
        public var `self`: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        @Named("startDate")
        public var startDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        @Named("userReleaseDate")
        public var userReleaseDate: String?
        @Named("userStartDate")
        public var userStartDate: String?

        public init(
            approvers: [Atlassian.Jira.VersionApprover]? = nil,
            archived: Bool? = nil,
            description: String? = nil,
            driver: String? = nil,
            expand: String? = nil,
            id: String? = nil,
            issuesStatusForFixVersion: Atlassian.Jira.VersionIssuesStatus? = nil,
            moveUnfixedIssuesTo: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            name: String? = nil,
            operations: [Atlassian.Jira.SimpleLink]? = nil,
            overdue: Bool? = nil,
            project: String? = nil,
            projectId: Int64? = nil,
            releaseDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
            released: Bool? = nil,
            self _self: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            startDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
            userReleaseDate: String? = nil,
            userStartDate: String? = nil
        ) {
            self.approvers = approvers
            self.archived = archived
            self.description = description
            self.driver = driver
            self.expand = expand
            self.id = id
            self.issuesStatusForFixVersion = issuesStatusForFixVersion
            self.moveUnfixedIssuesTo = moveUnfixedIssuesTo
            self.name = name
            self.operations = operations
            self.overdue = overdue
            self.project = project
            self.projectId = projectId
            self.releaseDate = releaseDate
            self.released = released
            self.`self` = _self
            self.startDate = startDate
            self.userReleaseDate = userReleaseDate
            self.userStartDate = userStartDate
        }
    }
}

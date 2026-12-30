public import Atlassian_Jira_Types_1
public import Coder
import Coder_Macros
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssueLink: Hashable, Sendable, JSON.Coded {
        @Named("inwardIssue")
        public var inwardIssue: Atlassian.Jira.LinkedIssue
        @Named("outwardIssue")
        public var outwardIssue: Atlassian.Jira.LinkedIssue
        public var type: Atlassian.Jira.IssueLinkType
        public var id: String?
        public var `self`: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        @inline(never)
        public init(
            inwardIssue: Atlassian.Jira.LinkedIssue,
            outwardIssue: Atlassian.Jira.LinkedIssue,
            type: Atlassian.Jira.IssueLinkType,
            id: String? = nil,
            self _self: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil
        ) {
            self.inwardIssue = inwardIssue
            self.outwardIssue = outwardIssue
            self.type = type
            self.id = id
            self.`self` = _self
        }
    }
}

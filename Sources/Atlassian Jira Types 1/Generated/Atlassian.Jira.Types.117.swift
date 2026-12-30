public import Coder
import Coder_Macros
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VersionUnresolvedIssuesCount: Hashable, Sendable, JSON.Coded {
        @Named("issuesCount")
        public var issuesCount: Int64?
        @Named("issuesUnresolvedCount")
        public var issuesUnresolvedCount: Int64?
        public var `self`: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(issuesCount: Int64? = nil, issuesUnresolvedCount: Int64? = nil, self _self: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil) {
            self.issuesCount = issuesCount
            self.issuesUnresolvedCount = issuesUnresolvedCount
            self.`self` = _self
        }
    }
}

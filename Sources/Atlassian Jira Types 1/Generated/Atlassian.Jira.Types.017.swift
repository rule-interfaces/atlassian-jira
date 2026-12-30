public import Coder
import Coder_Macros
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ComponentIssuesCount: Hashable, Sendable, JSON.Coded {
        @Named("issueCount")
        public var issueCount: Int64?
        public var `self`: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(issueCount: Int64? = nil, self _self: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil) {
            self.issueCount = issueCount
            self.`self` = _self
        }
    }
}

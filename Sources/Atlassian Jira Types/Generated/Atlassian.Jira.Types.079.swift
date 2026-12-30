public import Atlassian_Jira_Types_1
public import Coder
import Coder_Macros
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Votes: Hashable, Sendable, JSON.Coded {
        @Named("hasVoted")
        public var hasVoted: Bool?
        public var `self`: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var voters: [Atlassian.Jira.User]?
        public var votes: Int64?

        public init(hasVoted: Bool? = nil, self _self: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil, voters: [Atlassian.Jira.User]? = nil, votes: Int64? = nil) {
            self.hasVoted = hasVoted
            self.`self` = _self
            self.voters = voters
            self.votes = votes
        }
    }
}

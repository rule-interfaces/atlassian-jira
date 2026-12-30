public import Atlassian_Jira_Types_1
public import Coder
import Coder_Macros
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChangedWorklogs: Hashable, Sendable, JSON.Coded {
        @Named("lastPage")
        public var lastPage: Bool?
        @Named("nextPage")
        public var nextPage: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var `self`: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var since: Int64?
        public var until: Int64?
        public var values: [Atlassian.Jira.ChangedWorklog]?

        public init(
            lastPage: Bool? = nil,
            nextPage: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            self _self: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            since: Int64? = nil,
            until: Int64? = nil,
            values: [Atlassian.Jira.ChangedWorklog]? = nil
        ) {
            self.lastPage = lastPage
            self.nextPage = nextPage
            self.`self` = _self
            self.since = since
            self.until = until
            self.values = values
        }
    }
}

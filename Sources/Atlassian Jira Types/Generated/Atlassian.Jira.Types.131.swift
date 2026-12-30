public import Atlassian_Jira_Types_1
public import Coder
import Coder_Macros
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PrioritySchemeWithPaginatedPrioritiesAndProjectsPage: Hashable, Sendable, JSON.Coded {
        @Named("isLast")
        public var isLast: Bool?
        @Named("maxResults")
        public var maxResults: Int32?
        @Named("nextPage")
        public var nextPage: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var `self`: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        @Named("startAt")
        public var startAt: Int64?
        public var total: Int64?
        public var values: [Atlassian.Jira.PrioritySchemeWithPaginatedPrioritiesAndProjects]?

        public init(
            isLast: Bool? = nil,
            maxResults: Int32? = nil,
            nextPage: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            self _self: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            startAt: Int64? = nil,
            total: Int64? = nil,
            values: [Atlassian.Jira.PrioritySchemeWithPaginatedPrioritiesAndProjects]? = nil
        ) {
            self.isLast = isLast
            self.maxResults = maxResults
            self.nextPage = nextPage
            self.`self` = _self
            self.startAt = startAt
            self.total = total
            self.values = values
        }
    }
}

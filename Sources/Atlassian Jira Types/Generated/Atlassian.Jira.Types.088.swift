public import Atlassian_Jira_Types_1
public import Coder
import Form_IETF_RFC_3986
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LinkedIssue: Hashable, Sendable, JSON.Coded {
        public var fields: Atlassian.Jira.Fields?
        public var id: String?
        public var key: String?
        public var `self`: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        @inline(never)
        public init(fields: Atlassian.Jira.Fields? = nil, id: String? = nil, key: String? = nil, self _self: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil) {
            self.fields = fields
            self.id = id
            self.key = key
            self.`self` = _self
        }
    }
}

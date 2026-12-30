public import Coder
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProjectIdentifiers: Hashable, Sendable, JSON.Coded {
        public var id: Int64
        public var key: String
        public var `self`: Coder::Coder.Text<IETF.RFC.`3986`.URI>

        public init(id: Int64, key: String, self _self: Coder::Coder.Text<IETF.RFC.`3986`.URI>) {
            self.id = id
            self.key = key
            self.`self` = _self
        }
    }
}

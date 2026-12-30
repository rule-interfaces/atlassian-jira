public import Coder
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssueLinkType: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var inward: String?
        public var name: String?
        public var outward: String?
        public var `self`: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(id: String? = nil, inward: String? = nil, name: String? = nil, outward: String? = nil, self _self: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil) {
            self.id = id
            self.inward = inward
            self.name = name
            self.outward = outward
            self.`self` = _self
        }
    }
}

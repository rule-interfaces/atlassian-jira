public import Coder
import Coder_Macros
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GroupName: Hashable, Sendable, JSON.Coded {
        @Named("groupId")
        public var groupId: String?
        public var name: String?
        public var `self`: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(groupId: String? = nil, name: String? = nil, self _self: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil) {
            self.groupId = groupId
            self.name = name
            self.`self` = _self
        }
    }
}

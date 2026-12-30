public import Coder
import Coder_Macros
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomFieldOption: Hashable, Sendable, JSON.Coded {
        public var `self`: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var value: String?

        public init(self _self: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil, value: String? = nil) {
            self.`self` = _self
            self.value = value
        }
    }
}

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BulkChangeOwnerDetails: Hashable, Sendable, JSON.Coded {
        @Named("autofixName")
        public var autofixName: Bool
        @Named("newOwner")
        public var newOwner: String

        public init(autofixName: Bool, newOwner: String) {
            self.autofixName = autofixName
            self.newOwner = newOwner
        }
    }
}

public import Atlassian_Jira_Types_1
public import Coder
import Coder_Macros
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RemoteIssueLink: Hashable, Sendable, JSON.Coded {
        public var application: Atlassian.Jira.Application?
        @Named("globalId")
        public var globalId: String?
        public var id: Int64?
        public var object: Atlassian.Jira.RemoteObject?
        public var relationship: String?
        public var `self`: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(
            application: Atlassian.Jira.Application? = nil,
            globalId: String? = nil,
            id: Int64? = nil,
            object: Atlassian.Jira.RemoteObject? = nil,
            relationship: String? = nil,
            self _self: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil
        ) {
            self.application = application
            self.globalId = globalId
            self.id = id
            self.object = object
            self.relationship = relationship
            self.`self` = _self
        }
    }
}

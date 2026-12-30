public import Coder
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProjectTemplateKey: Hashable, Sendable, JSON.Coded {
        public var key: String?
        public var uuid: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(key: String? = nil, uuid: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) {
            self.key = key
            self.uuid = uuid
        }
    }
}

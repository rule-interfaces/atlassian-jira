public import Coder
import Coder_Macros
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ServiceRegistryTier: Hashable, Sendable, JSON.Coded {
        public var description: String?
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var level: Int64?
        public var name: String?
        @Named("nameKey")
        public var nameKey: String?

        public init(description: String? = nil, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil, level: Int64? = nil, name: String? = nil, nameKey: String? = nil) {
            self.description = description
            self.id = id
            self.level = level
            self.name = name
            self.nameKey = nameKey
        }
    }
}

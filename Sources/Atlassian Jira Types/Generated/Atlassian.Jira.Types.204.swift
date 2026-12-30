public import Atlassian_Jira_Types_1
public import Coder
import Coder_Macros
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ServiceRegistry: Hashable, Sendable, JSON.Coded {
        public var description: String?
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var name: String?
        @Named("organizationId")
        public var organizationId: String?
        public var revision: String?
        @Named("serviceTier")
        public var serviceTier: Atlassian.Jira.ServiceRegistryTier?

        public init(
            description: String? = nil,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            name: String? = nil,
            organizationId: String? = nil,
            revision: String? = nil,
            serviceTier: Atlassian.Jira.ServiceRegistryTier? = nil
        ) {
            self.description = description
            self.id = id
            self.name = name
            self.organizationId = organizationId
            self.revision = revision
            self.serviceTier = serviceTier
        }
    }
}

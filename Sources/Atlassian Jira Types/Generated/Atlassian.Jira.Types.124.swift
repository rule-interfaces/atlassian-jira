public import Atlassian_Jira_Types_1
import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StatePolicyDocument: Hashable, Sendable, JSON.Coded {
        public var id: String?
        @Named("isDefault")
        public var isDefault: Bool?
        @Named("policyDescription")
        public var policyDescription: String?
        @Named("policyName")
        public var policyName: String?
        @Named("rulesByDomain")
        public var rulesByDomain: [String: [Atlassian.Jira.StatePolicyRule]]?
        public var version: Int64?

        public init(
            id: String? = nil,
            isDefault: Bool? = nil,
            policyDescription: String? = nil,
            policyName: String? = nil,
            rulesByDomain: [String: [Atlassian.Jira.StatePolicyRule]]? = nil,
            version: Int64? = nil
        ) {
            self.id = id
            self.isDefault = isDefault
            self.policyDescription = policyDescription
            self.policyName = policyName
            self.rulesByDomain = rulesByDomain
            self.version = version
        }
    }
}

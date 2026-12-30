import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PolicySummary: Hashable, Sendable, JSON.Coded {
        @Named("appliedProjectIds")
        public var appliedProjectIds: [Int64]?
        public var id: String?
        @Named("isDefault")
        public var isDefault: Bool?
        @Named("policyDescription")
        public var policyDescription: String?
        @Named("policyName")
        public var policyName: String?
        public var version: Int64?

        public init(appliedProjectIds: [Int64]? = nil, id: String? = nil, isDefault: Bool? = nil, policyDescription: String? = nil, policyName: String? = nil, version: Int64? = nil) {
            self.appliedProjectIds = appliedProjectIds
            self.id = id
            self.isDefault = isDefault
            self.policyDescription = policyDescription
            self.policyName = policyName
            self.version = version
        }
    }
}

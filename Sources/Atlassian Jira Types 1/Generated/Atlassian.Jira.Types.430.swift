import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FieldAssociationItemPayload: Hashable, Sendable, JSON.Coded {
        public var description: String?
        public var pcri: String?
        @Named("qualifierId")
        public var qualifierId: String?
        @Named("qualifierType")
        public var qualifierType: String?
        @Named("rendererType")
        public var rendererType: String?
        public var required: Bool?

        public init(description: String? = nil, pcri: String? = nil, qualifierId: String? = nil, qualifierType: String? = nil, rendererType: String? = nil, required: Bool? = nil) {
            self.description = description
            self.pcri = pcri
            self.qualifierId = qualifierId
            self.qualifierType = qualifierType
            self.rendererType = rendererType
            self.required = required
        }
    }
}

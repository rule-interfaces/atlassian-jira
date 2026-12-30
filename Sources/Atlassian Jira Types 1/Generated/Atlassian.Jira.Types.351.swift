import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FieldLayoutSchemePayload: Hashable, Sendable, JSON.Coded {
        @Named("defaultFieldLayout")
        public var defaultFieldLayout: String?
        public var description: String?
        @Named("explicitMappings")
        public var explicitMappings: [String: String]?
        public var name: String?
        public var pcri: String?

        public init(defaultFieldLayout: String? = nil, description: String? = nil, explicitMappings: [String: String]? = nil, name: String? = nil, pcri: String? = nil) {
            self.defaultFieldLayout = defaultFieldLayout
            self.description = description
            self.explicitMappings = explicitMappings
            self.name = name
            self.pcri = pcri
        }
    }
}

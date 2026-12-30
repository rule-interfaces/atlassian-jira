import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssueTypeScreenSchemePayload: Hashable, Sendable, JSON.Coded {
        @Named("defaultScreenScheme")
        public var defaultScreenScheme: String?
        public var description: String?
        @Named("explicitMappings")
        public var explicitMappings: [String: String]?
        public var name: String?
        public var pcri: String?

        public init(defaultScreenScheme: String? = nil, description: String? = nil, explicitMappings: [String: String]? = nil, name: String? = nil, pcri: String? = nil) {
            self.defaultScreenScheme = defaultScreenScheme
            self.description = description
            self.explicitMappings = explicitMappings
            self.name = name
            self.pcri = pcri
        }
    }
}

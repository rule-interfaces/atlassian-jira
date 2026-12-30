public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FieldLayoutPayload: Hashable, Sendable, JSON.Coded {
        public var configuration: [Atlassian.Jira.FieldLayoutConfiguration]?
        public var description: String?
        public var name: String?
        public var pcri: String?

        public init(configuration: [Atlassian.Jira.FieldLayoutConfiguration]? = nil, description: String? = nil, name: String? = nil, pcri: String? = nil) {
            self.configuration = configuration
            self.description = description
            self.name = name
            self.pcri = pcri
        }
    }
}

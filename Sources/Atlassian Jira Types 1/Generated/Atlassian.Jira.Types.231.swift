import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecuritySchemeWithProjects: Hashable, Sendable, JSON.Coded {
        public var id: Int64
        public var name: String
        public var `self`: String
        @Named("defaultLevel")
        public var defaultLevel: Int64?
        public var description: String?
        @Named("projectIds")
        public var projectIds: [Int64]?
        @JSON_Macros::Rest
        public var additional: [String: JSON]

        public init(id: Int64, name: String, self _self: String, defaultLevel: Int64? = nil, description: String? = nil, projectIds: [Int64]? = nil, additional: [String: JSON] = [:]) {
            self.id = id
            self.name = name
            self.`self` = _self
            self.defaultLevel = defaultLevel
            self.description = description
            self.projectIds = projectIds
            self.additional = additional
        }
    }
}

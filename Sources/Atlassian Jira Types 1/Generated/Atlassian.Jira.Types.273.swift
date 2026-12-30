import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResolutionJson: Hashable, Sendable, JSON.Coded {
        public var `default`: Bool?
        public var description: String?
        @Named("iconUrl")
        public var iconUrl: String?
        public var id: String?
        public var name: String?
        public var `self`: String?

        public init(default: Bool? = nil, description: String? = nil, iconUrl: String? = nil, id: String? = nil, name: String? = nil, self _self: String? = nil) {
            self.`default` = `default`
            self.description = description
            self.iconUrl = iconUrl
            self.id = id
            self.name = name
            self.`self` = _self
        }
    }
}

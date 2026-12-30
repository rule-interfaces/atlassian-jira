import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FieldConfigurationItem: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var description: String?
        @Named("isHidden")
        public var isHidden: Bool?
        @Named("isRequired")
        public var isRequired: Bool?
        public var renderer: String?

        public init(id: String, description: String? = nil, isHidden: Bool? = nil, isRequired: Bool? = nil, renderer: String? = nil) {
            self.id = id
            self.description = description
            self.isHidden = isHidden
            self.isRequired = isRequired
            self.renderer = renderer
        }
    }
}

import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FieldAssociationParameters: Hashable, Sendable, JSON.Coded {
        @Named("isRequired")
        public var isRequired: Bool
        public var description: String?
        @Named("rendererType")
        public var rendererType: String?

        public init(isRequired: Bool, description: String? = nil, rendererType: String? = nil) {
            self.isRequired = isRequired
            self.description = description
            self.rendererType = rendererType
        }
    }
}

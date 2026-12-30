import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SearchResultWorkTypeParameters: Hashable, Sendable, JSON.Coded {
        public var description: String?
        @Named("isRequired")
        public var isRequired: Bool?
        @Named("rendererType")
        public var rendererType: String?
        @Named("workTypeId")
        public var workTypeId: String?

        public init(description: String? = nil, isRequired: Bool? = nil, rendererType: String? = nil, workTypeId: String? = nil) {
            self.description = description
            self.isRequired = isRequired
            self.rendererType = rendererType
            self.workTypeId = workTypeId
        }
    }
}

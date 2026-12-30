import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkTypeParameters: Hashable, Sendable, JSON.Coded {
        @Named("isRequired")
        public var isRequired: Bool
        @Named("workTypeId")
        public var workTypeId: Int64
        public var description: String?
        @Named("rendererType")
        public var rendererType: String?

        public init(isRequired: Bool, workTypeId: Int64, description: String? = nil, rendererType: String? = nil) {
            self.isRequired = isRequired
            self.workTypeId = workTypeId
            self.description = description
            self.rendererType = rendererType
        }
    }
}

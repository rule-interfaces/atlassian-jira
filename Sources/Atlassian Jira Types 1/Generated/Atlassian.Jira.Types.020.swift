import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateFieldAssociationsRequestItem: Hashable, Sendable, JSON.Coded {
        @Named("schemeIds")
        public var schemeIds: [Int64]
        @Named("restrictedToWorkTypes")
        public var restrictedToWorkTypes: [Int64]?

        public init(schemeIds: [Int64], restrictedToWorkTypes: [Int64]? = nil) {
            self.schemeIds = schemeIds
            self.restrictedToWorkTypes = restrictedToWorkTypes
        }
    }
}

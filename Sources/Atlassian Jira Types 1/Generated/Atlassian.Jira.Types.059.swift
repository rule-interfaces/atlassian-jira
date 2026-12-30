import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssueFilterForBulkPropertySet: Hashable, Sendable, JSON.Coded {
        @Named("currentValue")
        public var currentValue: JSON?
        @Named("entityIds")
        public var entityIds: [Int64]?
        @Named("hasProperty")
        public var hasProperty: Bool?

        public init(currentValue: JSON? = nil, entityIds: [Int64]? = nil, hasProperty: Bool? = nil) {
            self.currentValue = currentValue
            self.entityIds = entityIds
            self.hasProperty = hasProperty
        }
    }
}

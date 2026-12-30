import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IncludedFields: Hashable, Sendable, JSON.Coded {
        @Named("actuallyIncluded")
        public var actuallyIncluded: [String]?
        public var excluded: [String]?
        public var included: [String]?

        public init(actuallyIncluded: [String]? = nil, excluded: [String]? = nil, included: [String]? = nil) {
            self.actuallyIncluded = actuallyIncluded
            self.excluded = excluded
            self.included = included
        }
    }
}

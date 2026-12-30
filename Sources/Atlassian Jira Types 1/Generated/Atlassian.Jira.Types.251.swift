import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetCrossProjectReleaseResponse: Hashable, Sendable, JSON.Coded {
        public var name: String?
        @Named("releaseIds")
        public var releaseIds: [Int64]?

        public init(name: String? = nil, releaseIds: [Int64]? = nil) {
            self.name = name
            self.releaseIds = releaseIds
        }
    }
}

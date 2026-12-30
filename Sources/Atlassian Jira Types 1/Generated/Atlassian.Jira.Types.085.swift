import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateCrossProjectReleaseRequest: Hashable, Sendable, JSON.Coded {
        public var name: String
        @Named("releaseIds")
        public var releaseIds: [Int64]?

        public init(name: String, releaseIds: [Int64]? = nil) {
            self.name = name
            self.releaseIds = releaseIds
        }
    }
}

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateCustomFieldRequest: Hashable, Sendable, JSON.Coded {
        @Named("customFieldId")
        public var customFieldId: Int64
        public var filter: Bool?

        public init(customFieldId: Int64, filter: Bool? = nil) {
            self.customFieldId = customFieldId
            self.filter = filter
        }
    }
}

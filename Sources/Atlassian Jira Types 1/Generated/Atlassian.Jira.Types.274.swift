public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HealthCheckResult: Hashable, Sendable, JSON.Coded {
        public var description: String?
        public var name: String?
        public var passed: Bool?

        public init(description: String? = nil, name: String? = nil, passed: Bool? = nil) {
            self.description = description
            self.name = name
            self.passed = passed
        }
    }
}

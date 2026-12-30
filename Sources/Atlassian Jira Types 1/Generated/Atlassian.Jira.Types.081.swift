public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PermissionHolder: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var expand: String?
        public var parameter: String?
        public var value: String?

        public init(type: String, expand: String? = nil, parameter: String? = nil, value: String? = nil) {
            self.type = type
            self.expand = expand
            self.parameter = parameter
            self.value = value
        }
    }
}

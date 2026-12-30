public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LicenseMetric: Hashable, Sendable, JSON.Coded {
        public var key: String?
        public var value: String?

        public init(key: String? = nil, value: String? = nil) {
            self.key = key
            self.value = value
        }
    }
}

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Locale: Hashable, Sendable, JSON.Coded {
        public var locale: String?

        public init(locale: String? = nil) {
            self.locale = locale
        }
    }
}

public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToLayoutPayload: Hashable, Sendable, JSON.Coded {
        public var port: Int32?
        public var status: String?

        public init(port: Int32? = nil, status: String? = nil) {
            self.port = port
            self.status = status
        }
    }
}

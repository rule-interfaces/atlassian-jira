import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FromLayoutPayload: Hashable, Sendable, JSON.Coded {
        @Named("fromPort")
        public var fromPort: Int32?
        public var status: String?
        @Named("toPortOverride")
        public var toPortOverride: Int32?

        public init(fromPort: Int32? = nil, status: String? = nil, toPortOverride: Int32? = nil) {
            self.fromPort = fromPort
            self.status = status
            self.toPortOverride = toPortOverride
        }
    }
}

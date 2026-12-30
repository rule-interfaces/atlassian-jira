import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VersionApprover: Hashable, Sendable, JSON.Coded {
        @Named("accountId")
        public var accountId: String?
        @Named("declineReason")
        public var declineReason: String?
        public var description: String?
        public var status: String?
        @JSON_Macros::Rest
        public var additional: [String: JSON]

        public init(accountId: String? = nil, declineReason: String? = nil, description: String? = nil, status: String? = nil, additional: [String: JSON] = [:]) {
            self.accountId = accountId
            self.declineReason = declineReason
            self.description = description
            self.status = status
            self.additional = additional
        }
    }
}

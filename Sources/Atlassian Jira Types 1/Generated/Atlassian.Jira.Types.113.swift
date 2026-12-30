import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UnrestrictedUserEmail: Hashable, Sendable, JSON.Coded {
        @Named("accountId")
        public var accountId: String?
        public var email: String?
        @JSON_Macros::Rest
        public var additional: [String: JSON]

        public init(accountId: String? = nil, email: String? = nil, additional: [String: JSON] = [:]) {
            self.accountId = accountId
            self.email = email
            self.additional = additional
        }
    }
}

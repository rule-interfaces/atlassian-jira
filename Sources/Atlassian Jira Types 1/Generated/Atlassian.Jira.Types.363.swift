public import Coder
import Coder_Macros
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SingleRedactionResponse: Hashable, Sendable, JSON.Coded {
        @Named("externalId")
        public var externalId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var successful: Bool

        public init(externalId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, successful: Bool) {
            self.externalId = externalId
            self.successful = successful
        }
    }
}

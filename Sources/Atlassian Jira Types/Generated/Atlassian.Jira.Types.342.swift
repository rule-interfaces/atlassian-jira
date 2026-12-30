public import Atlassian_Jira_Types_1
import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListOperand: Hashable, Sendable, JSON.Coded {
        public var values: [Atlassian.Jira.JqlQueryUnitaryOperand]
        @Named("encodedOperand")
        public var encodedOperand: String?

        public init(values: [Atlassian.Jira.JqlQueryUnitaryOperand], encodedOperand: String? = nil) {
            self.values = values
            self.encodedOperand = encodedOperand
        }
    }
}

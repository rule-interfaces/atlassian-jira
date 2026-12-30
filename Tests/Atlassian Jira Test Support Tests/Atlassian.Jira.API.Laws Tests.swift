import Atlassian_Jira
import Atlassian_Jira_Test_Support
import Testing

@Suite struct `Atlassian.Jira.API.Laws Tests` {}

extension `Atlassian.Jira.API.Laws Tests` {
    @Test
    func `a user names a call type and makes the call through the public import`() async throws {
        let call: Atlassian.Jira.API.Call = .project(.get(.init(projectIdOrKey: "ED", .init())))
        let api = Atlassian.Jira.API(sending: { request in
            guard request.target.reference == "/rest/api/3/project/ED" else { return HTTP.Router.Response(status: .notFound) }
            return HTTP.Router.Response(status: .ok, headers: [], content: #"{"key":"ED"}"#.utf8.map(Byte.init(bitPattern:)))
        })

        #expect(try Atlassian.Jira.API.router.request(for: call).target.reference == "/rest/api/3/project/ED")
        #expect(try Atlassian.Jira.API.Laws.reads(call))
        #expect(try await Atlassian.Jira.Path(api).project("ED").get().key == "ED")
    }
}

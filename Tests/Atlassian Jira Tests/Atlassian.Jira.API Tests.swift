import Atlassian_Jira
import Atlassian_Jira_Test_Support
import Byte
import HTTP
import HTTP_Router
import HTTP_Router_Interface
import IETF_RFC_9110
import JSON
import Testing

@Suite struct `Atlassian.Jira.API Tests` {}

extension `Atlassian.Jira.API Tests` {
    static func answering(
        _ status: IETF.RFC.`9110`.Status,
        _ body: String = "",
        type: String = "application/json",
        headers: [IETF.RFC.`9110`.Field] = []
    ) -> Atlassian.Jira.Path {
        Atlassian.Jira.Path(
            Atlassian.Jira.API(sending: { _ in
                var response = HTTP.Router.Response(status: status, headers: [], content: body.utf8.map(Byte.init(bitPattern:)))
                if !body.isEmpty { response.headers.append(field("Content-Type", type)) }
                for header in headers { response.headers.append(header) }
                return response
            })
        )
    }

    static func field(_ name: String, _ value: String) -> IETF.RFC.`9110`.Field {
        IETF.RFC.`9110`.Field(name: .init(unchecked: name), value: .init(unchecked: value))
    }

    @Test
    func `an issue is read with its fields as the vendor sends them`() async throws {
        let jira = Self.answering(.ok, #"{"id":"10002","key":"ED-1","self":"https://example.atlassian.net/rest/api/3/issue/10002","fields":{"summary":"Main order flow broken"}}"#)
        let issue = try await jira.issue("ED-1").get()

        #expect(issue.id == "10002")
        #expect(issue.key == "ED-1")
        #expect(issue.fields?["summary"] == "Main order flow broken")
    }

    @Test
    func `a comment keeps its time as text`() async throws {
        let jira = Self.answering(.ok, #"{"id":"10000","created":"2021-01-17T12:34:00.000+0000","body":{"type":"doc","version":1,"content":[]}}"#)
        let comment = try await jira.issue("ED-1").comment("10000").get()

        #expect(comment.created?.text == "2021-01-17T12:34:00.000+0000")
        #expect(comment.body?["type"] == "doc")
    }

    @Test
    func `a property is set where Jira answers without a body`() async throws {
        for status in [IETF.RFC.`9110`.Status.ok, .created] {
            await #expect(throws: Never.self) {
                try await Self.answering(status).issue("ED-1").properties("work").set(["done": true])
            }
        }
    }

    @Test
    func `an edited issue is given where the caller asks for it, and is absent elsewhere`() async throws {
        let given = try await Self.answering(.ok, #"{"id":"10002","key":"ED-1"}"#).issue("ED-1").update(returnIssue: true, fields: ["summary": "New"])
        let absent = try await Self.answering(.noContent).issue("ED-1").update(fields: ["summary": "New"])

        #expect(given?.key == "ED-1")
        #expect(absent == nil)
    }

    @Test
    func `an attachment is its bytes, or the address Jira sends the caller to`() async throws {
        let bytes = try await Self.answering(.ok, "PNG", type: "image/png").attachment.content("10000").getReply(redirect: false)
        let moved = try await Self.answering(.seeOther, headers: [Self.field("Location", "https://api.media.atlassian.com/file/1")])
            .attachment.content("10000").getReply()

        #expect(bytes.headers.contentType == "image/png")
        #expect(moved.status == .seeOther)
        #expect(moved.headers.location?.text == "https://api.media.atlassian.com/file/1")
    }

    @Test
    func `a refusal gives Jira's messages and what is wrong with each field`() async {
        let jira = Self.answering(.badRequest, #"{"errorMessages":["Field 'priority' is required"],"errors":{"summary":"Summary is required."}}"#)

        await #expect(
            throws: Atlassian.Jira.Failure.refused(.badRequest, messages: ["Field 'priority' is required"], fields: ["summary": "Summary is required."])
        ) {
            _ = try await jira.issue("ED-1").get()
        }
    }

    @Test
    func `a refusal in one message, or in none that can be read, keeps its status`() async {
        await #expect(throws: Atlassian.Jira.Failure.refused(.unauthorized, messages: ["Client must be authenticated"], fields: [:])) {
            _ = try await Self.answering(.unauthorized, #"{"message":"Client must be authenticated","code":401}"#).myself.get()
        }
        await #expect(throws: Atlassian.Jira.Failure.refused(.notFound, messages: [], fields: [:])) {
            _ = try await Self.answering(.notFound, "<html></html>", type: "text/html").myself.get()
        }
    }

    @Test
    func `a refusal is written as it is read`() throws {
        let failure = Atlassian.Jira.Failure.refused(.badRequest, messages: ["No"], fields: ["summary": "Required"])
        var response = HTTP.Router.Response(status: .ok)
        try Atlassian.Jira.Failure.Refusal().serialize(failure, into: &response)

        #expect(try Atlassian.Jira.Failure.Refusal().parse(&response) == failure)
    }
}

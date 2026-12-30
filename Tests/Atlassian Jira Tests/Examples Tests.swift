import JSON
import Testing

@Suite struct `Examples Tests` {}

extension `Examples Tests` {
    @Test
    func `every reply Atlassian gives as an example is read and written, but one that states a day as a number`() throws {
        let (examples, unread) = try Examples.all()
        #expect(examples.count > 380)
        #expect(unread == ["get /rest/api/3/user/email 200"])
        var lost: [String] = []
        for example in examples {
            guard let reading = Examples.readings[example.schema] else {
                lost.append("\(example.place): \(example.schema) has no reading")
                continue
            }
            for json in example.isList ? example.json.array ?? [] : [example.json] {
                do throws(JSON.Error) {
                    if try !reading(json) { lost.append("\(example.place): written otherwise than read") }
                } catch {
                    lost.append("\(example.place): \(error)")
                }
            }
        }
        #expect(lost == ["get /rest/api/3/project/{projectIdOrKey}/versions 200: at releaseDate, byte 138: Type mismatch: expected string, got number"])
    }
}

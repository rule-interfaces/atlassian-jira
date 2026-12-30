import Byte
import File_System
import JSON
import Testing

enum Examples {}

extension Examples {

    struct Example {
        var place: String
        var schema: String
        var isList: Bool
        var json: JSON
    }

    private static func members(_ json: JSON) -> [(key: String, value: JSON)] { json.object ?? [] }

    private static func text(_ json: JSON) throws(JSON.Error) -> String? {
        json.isString ? try String.coder.parse(json: json) : nil
    }

    private static func parsed(_ example: JSON) throws(JSON.Error) -> JSON? {
        guard let written = try text(example) else { return example }
        do throws(JSON.Error) {
            return try JSON.parse(written)
        } catch {
            return nil
        }
    }

    static func all() throws -> (read: [Example], unread: [String]) {
        let folder = #filePath.split(omittingEmptySubsequences: false, whereSeparator: { $0 == "/" || $0 == "\\" }).dropLast(2).joined(separator: "/")
        let bytes = try #require(try File(File.Path("\(folder)/Fixtures/swagger-v3.v3.json")).read.existing())
        let description = try JSON.parse(String(decoding: bytes.map(\.underlying), as: UTF8.self))
        var examples: [Example] = []
        var unread: [String] = []
        for (path, item) in members(description["paths"]) {
            for (method, operation) in members(item) {
                for (status, reply) in members(operation["responses"]) where status.hasPrefix("2") {
                    let media = reply["content"]["application/json"]
                    let example = media["example"]
                    let isList = media["schema"]["items"].isObject
                    let schema = isList ? media["schema"]["items"] : media["schema"]
                    guard !example.isNull, let name = try text(schema["$ref"])?.split(separator: "/").last else { continue }
                    let place = "\(method) \(path) \(status)"
                    guard let json = try parsed(example) else {
                        unread.append(place)
                        continue
                    }
                    examples.append(.init(place: place, schema: String(name), isList: isList, json: json))
                }
            }
        }
        return (examples, unread)
    }
}

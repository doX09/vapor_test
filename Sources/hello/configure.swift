import Vapor
import MetaCodable

// configures your application
public func configure(_ app: Application) async throws {
    // JSON 数据
    let jsonString = """
    {
      "code": 200,
      "msg": "Success",
      "data": {
        "taskStatus": "processing",
        "songStatus": 30
      }
    }
    """

    // 解码
    do {
        let decoder = JSONDecoder()
        let response = try decoder.decode(Coordinate.self, from: jsonString.data(using: .utf8)!)
        print(response)
    } catch {
        print("Decoding error: \(error)")
    }
    
    try routes(app)
}

@Codable
struct Coordinate {
    var latitude: Double
    var longitude: Double

    @CodedIn("additionalInfo")
    var elevation: Double
}

import Vapor
import IkigaJSON

// configures your application
public func configure(_ app: Application) async throws {
    // uncomment to serve files from /Public folder
    // app.middleware.use(FileMiddleware(publicDirectory: app.directory.publicDirectory))
    var user = JSONObject()
    user["username"] = "Joannis"
    user["roles"] = ["admin", "moderator", "user"] as JSONArray
    user["programmer"] = true

    print(user.string)

    print(user["username"].string)
    
    var decoder = IkigaJSONDecoder()
    let mo = try decoder.decode(User.self, from: ["id": 3, "name": "asdads"])
    print(mo)
    // register routes
    try routes(app)
}

struct User: Codable {
    let id: Int
    let name: String
}

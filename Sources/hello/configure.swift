import Vapor
import SmartCodable

// configures your application
public func configure(_ app: Application) async throws {
    // uncomment to serve files from /Public folder
    // app.middleware.use(FileMiddleware(publicDirectory: app.directory.publicDirectory))
    let dict: [String: Any] = [
        "dict": ["name": "Lisa"],
        "arr": [1,2,3],
        "any": "Mccc"
    ]

    let model = Model.deserialize(from: dict)
    print(model)
    // register routes
    try routes(app)
}

struct Model: SmartCodable {
    var name: String = ""
    var age: Int?
    
    static func mappingForKey() -> [SmartKeyTransformer]? {
        [
            CodingKeys.name <--- ["nickName", "realName"],
            CodingKeys.age <--- "stu_age",
        ]
    }
}

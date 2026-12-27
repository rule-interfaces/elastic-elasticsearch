public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InferenceFileContent: Hashable, Sendable, JSON.Coded {
        public var fileData: String
        public var filename: String

        public init(fileData: String, filename: String) {
            self.fileData = fileData
            self.filename = filename
        }
    }
}

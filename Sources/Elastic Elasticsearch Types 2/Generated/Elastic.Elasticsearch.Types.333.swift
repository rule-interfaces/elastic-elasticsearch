public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct XpackInfoNativeCodeInformation: Hashable, Sendable, JSON.Coded {
        public var buildHash: String
        public var version: String

        public init(buildHash: String, version: String) {
            self.buildHash = buildHash
            self.version = version
        }
    }
}

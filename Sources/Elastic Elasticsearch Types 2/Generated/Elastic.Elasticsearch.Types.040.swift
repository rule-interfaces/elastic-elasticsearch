public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LicensePostAcknowledgement: Hashable, Sendable, JSON.Coded {
        public var license: [String]
        public var message: String

        public init(license: [String], message: String) {
            self.license = license
            self.message = message
        }
    }
}

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LogstashPipelineMetadata: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var version: String

        public init(type: String, version: String) {
            self.type = type
            self.version = version
        }
    }
}

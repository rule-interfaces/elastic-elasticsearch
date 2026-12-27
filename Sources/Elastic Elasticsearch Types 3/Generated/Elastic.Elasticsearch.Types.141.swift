public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ElasticsearchVersionInfo: Hashable, Sendable, JSON.Coded {
        public var buildDate: Elastic.Elasticsearch.DateTime
        public var buildFlavor: String
        public var buildHash: String
        public var buildSnapshot: Bool
        public var buildType: String
        public var luceneVersion: String
        public var minimumIndexCompatibilityVersion: String
        public var minimumWireCompatibilityVersion: String
        public var number: String

        public init(
            buildDate: Elastic.Elasticsearch.DateTime,
            buildFlavor: String,
            buildHash: String,
            buildSnapshot: Bool,
            buildType: String,
            luceneVersion: String,
            minimumIndexCompatibilityVersion: String,
            minimumWireCompatibilityVersion: String,
            number: String
        ) {
            self.buildDate = buildDate
            self.buildFlavor = buildFlavor
            self.buildHash = buildHash
            self.buildSnapshot = buildSnapshot
            self.buildType = buildType
            self.luceneVersion = luceneVersion
            self.minimumIndexCompatibilityVersion = minimumIndexCompatibilityVersion
            self.minimumWireCompatibilityVersion = minimumWireCompatibilityVersion
            self.number = number
        }
    }
}

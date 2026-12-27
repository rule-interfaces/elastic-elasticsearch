public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ElasticsearchVersionMinInfo: Hashable, Sendable, JSON.Coded {
        public var buildFlavor: String
        public var minimumIndexCompatibilityVersion: String
        public var minimumWireCompatibilityVersion: String
        public var number: String

        public init(buildFlavor: String, minimumIndexCompatibilityVersion: String, minimumWireCompatibilityVersion: String, number: String) {
            self.buildFlavor = buildFlavor
            self.minimumIndexCompatibilityVersion = minimumIndexCompatibilityVersion
            self.minimumWireCompatibilityVersion = minimumWireCompatibilityVersion
            self.number = number
        }
    }
}

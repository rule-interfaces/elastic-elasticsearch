public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct XpackUsageSsl: Hashable, Sendable, JSON.Coded {
        public var http: Elastic.Elasticsearch.XpackUsageFeatureToggle
        public var transport: Elastic.Elasticsearch.XpackUsageFeatureToggle

        public init(http: Elastic.Elasticsearch.XpackUsageFeatureToggle, transport: Elastic.Elasticsearch.XpackUsageFeatureToggle) {
            self.http = http
            self.transport = transport
        }
    }
}

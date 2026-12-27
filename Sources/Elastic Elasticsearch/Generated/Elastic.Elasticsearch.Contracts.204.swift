public import Elastic_Elasticsearch_Calls_1
public import Elastic_Elasticsearch_Contracts_2
public import Elastic_Elasticsearch_Types

extension Elastic.Elasticsearch.Path {
    public struct Feature: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let feature: String
    }
}

extension Elastic.Elasticsearch.Path {
    public func feature(_ feature: String) -> Elastic.Elasticsearch.Path.Feature { .init(contract: contract, feature: feature) }
}

extension Elastic.Elasticsearch.Path.Feature {
    public func get(timeout: String? = nil, verbose: Bool? = nil, size: Int64? = nil) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts2.HealthReport.Reply.GetFeature {
        try await self.contract.healthReport.get(feature: self.feature, ElasticElasticsearchContracts2.HealthReport.Request.GetFeatureQuery(timeout: timeout, verbose: verbose, size: size))
    }
}

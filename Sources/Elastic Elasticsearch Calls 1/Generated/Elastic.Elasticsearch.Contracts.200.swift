import Elastic_Elasticsearch_Contracts_4
public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_3
public import Elastic_Elasticsearch_Types_4

extension Elastic.Elasticsearch.Path.Inference {
    public struct RegionPolicy: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path.Inference {
    public var regionPolicy: Elastic.Elasticsearch.Path.Inference.RegionPolicy { .init(contract: contract) }
}

extension Elastic.Elasticsearch.Path.Inference.RegionPolicy {
    public func get() async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.InferenceRegionPolicyDoc { try await self.contract.inference.regionPolicy.get() }

    public func replace(regionPolicy: Elastic.Elasticsearch.InferenceRegionPolicy, force: Bool? = nil) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.InferenceRegionPolicyDoc {
        try await self.contract.inference.regionPolicy.replace(
            ElasticElasticsearchContracts4.Inference.RegionPolicy.Request.ReplaceQuery(force: force),
            ElasticElasticsearchContracts4.Inference.RegionPolicy.Request.Replace(regionPolicy: regionPolicy)
        )
    }

    public func delete() async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.AcknowledgedResponseBase { try await self.contract.inference.regionPolicy.delete() }
}

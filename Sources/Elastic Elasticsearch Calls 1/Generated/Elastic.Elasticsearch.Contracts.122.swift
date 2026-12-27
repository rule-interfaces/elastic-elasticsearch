public import Elastic_Elasticsearch_Contracts_2
public import Elastic_Elasticsearch_Types

extension Elastic.Elasticsearch.Path {
    public struct FieldCaps: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path {
    public var fieldCaps: Elastic.Elasticsearch.Path.FieldCaps { .init(contract: contract) }
}

extension Elastic.Elasticsearch.Path.FieldCaps {
    public func get(
        _ query: ElasticElasticsearchContracts2.FieldCaps.RequestValues.GetQuery2,
        _ request: ElasticElasticsearchContracts2.FieldCaps.RequestValues.GetQuery
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts2.FieldCaps.Reply.GetQuery {
        try await self.contract.fieldCaps.get(query, request)
    }

    public func callAsFunction(
        _ query: ElasticElasticsearchContracts2.FieldCaps.RequestValues.CallAsFunctionQuery2,
        _ request: ElasticElasticsearchContracts2.FieldCaps.RequestValues.CallAsFunctionQuery
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts2.FieldCaps.Reply.CallAsFunctionQuery {
        try await self.contract.fieldCaps(query, request)
    }
}

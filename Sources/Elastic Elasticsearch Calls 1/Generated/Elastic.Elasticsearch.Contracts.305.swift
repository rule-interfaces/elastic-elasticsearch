public import Elastic_Elasticsearch_Contracts_5
public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1

extension Elastic.Elasticsearch.Path.Ml {
    public struct Filter: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let filterId: String
    }
}

extension Elastic.Elasticsearch.Path.Ml {
    public func filter(_ filterId: String) -> Elastic.Elasticsearch.Path.Ml.Filter { .init(contract: contract, filterId: filterId) }
}

extension Elastic.Elasticsearch.Path.Ml.Filter {
    public func get(from: Int64? = nil, size: Int64? = nil) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts5.Ml.Filters.Reply.GetFilterId {
        try await self.contract.ml.filters.get(filterId: self.filterId, ElasticElasticsearchContracts5.Ml.Filters.Request.GetFilterIdQuery(from: from, size: size))
    }

    public func replace(description: String? = nil, items: [String]? = nil) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts5.Ml.Filters.Reply.Replace {
        try await self.contract.ml.filters.replace(filterId: self.filterId, ElasticElasticsearchContracts5.Ml.Filters.Request.Replace(description: description, items: items))
    }

    public func delete() async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.AcknowledgedResponseBase { try await self.contract.ml.filters.delete(filterId: self.filterId) }

    public func update(
        addItems: [String]? = nil,
        description: String? = nil,
        removeItems: [String]? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts5.Ml.Filters.Reply.Update {
        try await self.contract.ml.filters.update(
            filterId: self.filterId,
            ElasticElasticsearchContracts5.Ml.Filters.Request.Update(addItems: addItems, description: description, removeItems: removeItems)
        )
    }
}

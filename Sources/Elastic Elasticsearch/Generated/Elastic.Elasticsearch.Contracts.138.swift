public import Elastic_Elasticsearch_Calls_1
public import Elastic_Elasticsearch_Contracts_7
public import Elastic_Elasticsearch_Types_1

extension Elastic.Elasticsearch.Path.Synonyms {
    public struct Item: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let id: String
    }
}

extension Elastic.Elasticsearch.Path.Synonyms {
    public func callAsFunction(_ id: String) -> Elastic.Elasticsearch.Path.Synonyms.Item { .init(contract: contract, id: id) }
}

extension Elastic.Elasticsearch.Path.Synonyms.Item {
    public func get(from: Int64? = nil, size: Int64? = nil, searchAfter: String? = nil) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts7.Synonyms.Reply.GetId {
        try await self.contract.synonyms.get(id: self.id, ElasticElasticsearchContracts7.Synonyms.Request.GetIdQuery(from: from, size: size, searchAfter: searchAfter))
    }

    public func replace(
        synonymsSet: ElasticElasticsearchContracts7.Synonyms.Request.ReplaceId.SynonymsSet,
        refresh: Bool? = nil,
        append: Bool? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts7.Synonyms.Reply.ReplaceId {
        try await self.contract.synonyms.replace(
            id: self.id,
            ElasticElasticsearchContracts7.Synonyms.Request.ReplaceIdQuery(refresh: refresh, append: append),
            ElasticElasticsearchContracts7.Synonyms.Request.ReplaceId(synonymsSet: synonymsSet)
        )
    }

    public func delete() async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.AcknowledgedResponseBase { try await self.contract.synonyms.delete(id: self.id) }
}

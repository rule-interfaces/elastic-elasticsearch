public import Elastic_Elasticsearch_Contracts_1
public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2

extension Elastic.Elasticsearch.Path.Cat.Recovery {
    public struct Item: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let index: String
    }
}

extension Elastic.Elasticsearch.Path.Cat.Recovery {
    public func callAsFunction(_ index: String) -> Elastic.Elasticsearch.Path.Cat.Recovery.Item { .init(contract: contract, index: index) }
}

extension Elastic.Elasticsearch.Path.Cat.Recovery.Item {
    public func list(
        activeOnly: Bool? = nil,
        detailed: Bool? = nil,
        index: Elastic.Elasticsearch.IndicesForm? = nil,
        h: Elastic.Elasticsearch.CatTypesCatRecoveryColumnsForm? = nil,
        s: Elastic.Elasticsearch.NamesForm? = nil,
        format: String? = nil,
        help: Bool? = nil,
        v: Bool? = nil,
        bytes: ElasticElasticsearchContracts1.Cat.Recovery.Request.ListIndexQuery.Bytes? = nil,
        time: ElasticElasticsearchContracts1.Cat.Recovery.Request.ListIndexQuery.Time? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> [Elastic.Elasticsearch.CatRecoveryRecoveryRecord] {
        try await self.contract.cat.recovery.list(
            index: self.index,
            ElasticElasticsearchContracts1.Cat.Recovery.Request.ListIndexQuery(
                activeOnly: activeOnly,
                detailed: detailed,
                index: index,
                h: h,
                s: s,
                format: format,
                help: help,
                v: v,
                bytes: bytes,
                time: time
            )
        )
    }
}

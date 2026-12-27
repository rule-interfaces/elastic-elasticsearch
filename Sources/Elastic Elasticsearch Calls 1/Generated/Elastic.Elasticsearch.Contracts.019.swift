public import Elastic_Elasticsearch_Contracts_1
public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2

extension Elastic.Elasticsearch.Path.Cat {
    public struct Fielddata: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path.Cat {
    public var fielddata: Elastic.Elasticsearch.Path.Cat.Fielddata { .init(contract: contract) }
}

extension Elastic.Elasticsearch.Path.Cat.Fielddata {
    public func list(
        fields: Elastic.Elasticsearch.FieldsForm? = nil,
        h: Elastic.Elasticsearch.CatTypesCatFieldDataColumnsForm? = nil,
        s: Elastic.Elasticsearch.NamesForm? = nil,
        format: String? = nil,
        help: Bool? = nil,
        v: Bool? = nil,
        bytes: ElasticElasticsearchContracts1.Cat.Fielddata.Request.ListQuery.Bytes? = nil,
        time: ElasticElasticsearchContracts1.Cat.Fielddata.Request.ListQuery.Time? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> [Elastic.Elasticsearch.CatFielddataFielddataRecord] {
        try await self.contract.cat.fielddata.list(
            ElasticElasticsearchContracts1.Cat.Fielddata.Request.ListQuery(fields: fields, h: h, s: s, format: format, help: help, v: v, bytes: bytes, time: time)
        )
    }
}

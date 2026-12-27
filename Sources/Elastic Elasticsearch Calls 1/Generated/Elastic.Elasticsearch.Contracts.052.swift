public import Elastic_Elasticsearch_Contracts_1
public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2

extension Elastic.Elasticsearch.Path.Cat {
    public struct Fields: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let fields: String
    }
}

extension Elastic.Elasticsearch.Path.Cat {
    public func fields(_ fields: String) -> Elastic.Elasticsearch.Path.Cat.Fields { .init(contract: contract, fields: fields) }
}

extension Elastic.Elasticsearch.Path.Cat.Fields {
    public func list(
        fields: Elastic.Elasticsearch.FieldsForm? = nil,
        h: Elastic.Elasticsearch.CatTypesCatFieldDataColumnsForm? = nil,
        s: Elastic.Elasticsearch.NamesForm? = nil,
        format: String? = nil,
        help: Bool? = nil,
        v: Bool? = nil,
        bytes: ElasticElasticsearchContracts1.Cat.Fielddata.Request.ListFieldsQuery.Bytes? = nil,
        time: ElasticElasticsearchContracts1.Cat.Fielddata.Request.ListFieldsQuery.Time? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> [Elastic.Elasticsearch.CatFielddataFielddataRecord] {
        try await self.contract.cat.fielddata.list(
            fields: self.fields,
            ElasticElasticsearchContracts1.Cat.Fielddata.Request.ListFieldsQuery(fields: fields, h: h, s: s, format: format, help: help, v: v, bytes: bytes, time: time)
        )
    }
}

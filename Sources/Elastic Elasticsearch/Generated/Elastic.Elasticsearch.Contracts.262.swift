public import Elastic_Elasticsearch_Calls_1
public import Elastic_Elasticsearch_Contracts_2
public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_4
public import JSON

extension Elastic.Elasticsearch.Path.Item {
    public struct Doc: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let index: String
    }
}

extension Elastic.Elasticsearch.Path.Item {
    public var doc: Elastic.Elasticsearch.Path.Item.Doc { .init(contract: contract, index: index) }
}

extension Elastic.Elasticsearch.Path.Item.Doc {
    public func create(_ query: ElasticElasticsearchContracts2.Doc.Request.CreateQuery, _ request: JSON) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.WriteResponseBase {
        try await self.contract.doc.create(index: self.index, query, request)
    }
}

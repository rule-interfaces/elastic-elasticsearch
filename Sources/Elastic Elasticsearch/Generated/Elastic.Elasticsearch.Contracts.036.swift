public import Elastic_Elasticsearch_Calls_1

extension Elastic.Elasticsearch.Path.Application.Collection {
    public struct Event: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let collectionName: String
    }
}

extension Elastic.Elasticsearch.Path.Application.Collection {
    public var event: Elastic.Elasticsearch.Path.Application.Collection.Event { .init(contract: contract, collectionName: collectionName) }
}

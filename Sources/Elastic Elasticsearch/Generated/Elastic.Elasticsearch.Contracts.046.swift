public import Elastic_Elasticsearch_Calls_1

extension Elastic.Elasticsearch.Path.Application {
    public struct Collection: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let collectionName: String
    }
}

extension Elastic.Elasticsearch.Path.Application {
    public func collection(_ collectionName: String) -> Elastic.Elasticsearch.Path.Application.Collection { .init(contract: contract, collectionName: collectionName) }
}

public import Elastic_Elasticsearch_Types

extension Elastic.Elasticsearch.Path {
    public struct Fleet: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path {
    public var fleet: Elastic.Elasticsearch.Path.Fleet { .init(contract: contract) }
}

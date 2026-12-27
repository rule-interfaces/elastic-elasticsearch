public import Elastic_Elasticsearch_Types

extension Elastic.Elasticsearch.Path {
    public struct Info: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path {
    public var info: Elastic.Elasticsearch.Path.Info { .init(contract: contract) }
}

extension Elastic.Elasticsearch.Path {
    public struct Remote: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path {
    public var remote: Elastic.Elasticsearch.Path.Remote { .init(contract: contract) }
}

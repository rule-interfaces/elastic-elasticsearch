public import HTTP
public import HTTP_Router_Interface
public import Interface

extension ElasticElasticsearchContracts8 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct TextStructure: TextStructure.Interface, Sendable {
        public protocol Interface {
            var findFieldStructure: ElasticElasticsearchContracts8.TextStructure.FindFieldStructure { get }
            var findMessageStructure: ElasticElasticsearchContracts8.TextStructure.FindMessageStructure { get }
            var findStructure: ElasticElasticsearchContracts8.TextStructure.FindStructure { get }
            var testGrokPattern: ElasticElasticsearchContracts8.TextStructure.TestGrokPattern { get }
        }
    }
}

extension ElasticElasticsearchContracts8.TextStructure: HTTP.Interface {}

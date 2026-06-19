
Feature: VPC 보안 정책
  Scenario: 모든 VPC는 DNS 호스트네임이 활성화되어야 한다
    Given I have resource that supports tags
    When its enable_dns_hostnames is false
    Then its an error

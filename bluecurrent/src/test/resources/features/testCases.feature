Feature: Event Driven Ingestion of Salesforce Objects into AHM Data lake

Scenario: A Connection Point Location record is created
   	Given a new Salesforce Location record with Record Type “Connection Point”
	When the record is created
	Then a Platform Event should be triggered
	And the event payload should include all prescribed Location and related Site Location fields including resolved __r reference values
	And the event should be delivered to AWS EventBridge successfully
	And the AHM Datalake should receive the payload via AWS EventBridge
	
	
Scenario: One of the Connection Point Location records is updated 
	Given a Salesforce Location record with Record Type “Connection Point” exists in Salesforce
	When any prescribed Location field is updated
	Then a Platform Event should be triggered
	And the event payload should reflect the latest field values including all prescribed Location and related Site Location fields including resolved __r reference values
	And the event payload should be delivered to AWS EventBridge successfully
	And the AHM Datalake should receive the payload via AWS EventBridge
	
	
Scenario: one of the prescribed Site Location values is updated
	Given a Salesforce Location record with Record Type “Connection Point” is linked to a Site Location
	When a prescribed Site Location field is updated
	Then a Platform Event should be triggered
	And the event payload should reflect the latest field values including all prescribed Location and related Site Location fields including resolved __r reference values
	And the event payload should be delivered to AWS EventBridge successfully
	And the AHM Datalake should receive the payload via AWS EventBridge
	
	
Scenario: Prevent data ingestion when creating non Connection Point Record Type 
	Given a new Salesforce Location record is created
	But the Record Type is not “Connection Point”
	When the record is created
	Then no Platform Event should be triggered
	And no data should be sent to the AHM Datalake
	
	
Scenario: Prevent data ingestion when updating non Connection Point Record Type 
	Given a Salesforce Location record exists in Salesforce
	But the Record Type is not “Connection Point”
	When the record is updated
	Then no Platform Event should be triggered
	And no data should be sent to the AHM Datalake	
	
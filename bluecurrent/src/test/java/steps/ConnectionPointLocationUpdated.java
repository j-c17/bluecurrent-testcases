package steps;

import io.cucumber.java.en.Given;
import io.cucumber.java.en.When;
import io.cucumber.java.en.Then;

public class ConnectionPointLocationUpdated {
	
	@Given("a Salesforce Location record with Record Type “Connection Point” exists in Salesforce")
	public void a_salesforce_location_record_with_record_type_connection_point_exists_in_salesforce() {
	    // Write code here that turns the phrase above into concrete actions
	}
	
	@When("any prescribed Location field is updated")
	public void any_prescribed_location_field_is_updated() {
	    // Write code here that turns the phrase above into concrete actions
	}
	
	@Then("the event payload should reflect the latest field values including all prescribed Location and related Site Location fields including resolved __r reference values")
	public void the_event_payload_should_reflect_the_latest_field_values_including_all_prescribed_location_and_related_site_location_fields_including_resolved___r_reference_values() {
	    // Write code here that turns the phrase above into concrete actions
	}
	
	@Then("the event payload should be delivered to AWS EventBridge successfully")
	public void the_event_payload_should_be_delivered_to_aws_event_bridge_successfully() {
	    // Write code here that turns the phrase above into concrete actions
	}

}

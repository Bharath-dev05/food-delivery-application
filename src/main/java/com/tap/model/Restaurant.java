package com.tap.model;

public class Restaurant {

	int restaurantId;
	String name;
	String cuisineType;
	int deliveryTime;
	String address;
	Double rating;
	boolean isActive;
	private String restaurantImageURL;

	public int getRestaurantId() {
		return restaurantId;
	}

	public void setRestaurantId(int restaurantId) {
		this.restaurantId = restaurantId;
	}

	public String getName() {
		return name;
	}

	public void setName(String name) {
		this.name = name;
	}

	public String getCuisineType() {
		return cuisineType;
	}

	public void setCuisineType(String cuisineType) {
		this.cuisineType = cuisineType;
	}

	public int getDeliveryTime() {
		return deliveryTime;
	}

	public void setDeliveryTime(int deliveryTime) {
		this.deliveryTime = deliveryTime;
	}

	public String getAddress() {
		return address;
	}

	public void setAddress(String address) {
		this.address = address;
	}

	public Double getRating() {
		return rating;
	}

	public void setRating(Double rating) {
		this.rating = rating;
	}

	public boolean isActive() {
		return isActive;
	}

	public void setActive(boolean isActive) {
		this.isActive = isActive;
	}

	public String getRestaurantImageURL() {
		return restaurantImageURL;
	}

	public void setRestaurantImageURL(String restaurantImageURL) {
		this.restaurantImageURL = restaurantImageURL;
	}

	@Override
	public String toString() {
		return "Restaurant [restaurantId=" + restaurantId + ", name=" + name + ", cuisineType=" + cuisineType
				+ ", deliveryTime=" + deliveryTime + ", address=" + address + ", rating=" + rating + ", isActive="
				+ isActive + ", restaurantImageURL=" + restaurantImageURL + "]";
	}

	public Restaurant(int restaurantId, String name, String cuisineType, int deliveryTime, String address,
			Double rating, boolean isActive, String restaurantImageURL) {

		this.restaurantId = restaurantId;
		this.name = name;
		this.cuisineType = cuisineType;
		this.deliveryTime = deliveryTime;
		this.address = address;
		this.rating = rating;
		this.isActive = isActive;
		this.restaurantImageURL = restaurantImageURL;
	}

	public Restaurant(String name, String cuisineType, int deliveryTime, String address, Double rating,
			boolean isActive) {

		this.name = name;
		this.cuisineType = cuisineType;
		this.deliveryTime = deliveryTime;
		this.address = address;
		this.rating = rating;
		this.isActive = isActive;
	}

	public Restaurant(String name, String cuisineType, int deliveryTime, String address, Double rating,
			boolean isActive, String restaurantImageURL) {
		super();
		this.name = name;
		this.cuisineType = cuisineType;
		this.deliveryTime = deliveryTime;
		this.address = address;
		this.rating = rating;
		this.isActive = isActive;
		this.restaurantImageURL = restaurantImageURL;
	}

	public Restaurant() {
		// TODO Auto-generated constructor stub
	}

}

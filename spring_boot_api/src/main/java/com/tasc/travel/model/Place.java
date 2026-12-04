package com.tasc.travel.model;

public class Place {
    private final int id;
    private final String name;
    private final String country;
    private final String imageUrl;
    private final double rating;

    public Place(int id, String name, String country, String imageUrl, double rating) {
        this.id = id;
        this.name = name;
        this.country = country;
        this.imageUrl = imageUrl;
        this.rating = rating;
    }

    public int getId() {
        return id;
    }

    public String getName() {
        return name;
    }

    public String getCountry() {
        return country;
    }

    public String getImageUrl() {
        return imageUrl;
    }

    public double getRating() {
        return rating;
    }
}

package com.tasc.travel.service;

import com.tasc.travel.model.Place;
import org.springframework.stereotype.Service;

import java.util.List;
import java.util.Optional;

@Service
public class PlaceService {
    private final List<Place> places = List.of(
        new Place(1, "Hoi An", "Vietnam",
            "https://images.unsplash.com/photo-1559592413-7cec4d0cae2b?w=900", 4.8),
        new Place(2, "Sai Gon", "Vietnam",
            "https://images.unsplash.com/photo-1583417319070-4a69db38a482?w=900", 4.7),
        new Place(3, "Da Nang", "Vietnam",
            "https://images.unsplash.com/photo-1530789253388-582c481c54b0?w=900", 4.9),
        new Place(4, "Ha Long Bay", "Vietnam",
            "https://images.unsplash.com/photo-1528127269322-539801943592?w=900", 4.9),
        new Place(5, "Tokyo", "Japan",
            "https://images.unsplash.com/photo-1540959733332-eab4de937a1e?w=900", 4.8),
        new Place(6, "Paris", "France",
            "https://images.unsplash.com/photo-1502602898657-3e91760cbb34?w=900", 4.7)
    );

    public List<Place> getAllPlace() {
        return places;
    }

    public Optional<Place> getPlaceById(int id) {
        return places.stream().filter(place -> place.getId() == id).findFirst();
    }
}

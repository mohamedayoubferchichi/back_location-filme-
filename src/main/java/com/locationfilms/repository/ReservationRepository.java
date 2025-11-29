package com.locationfilms.repository;

import com.locationfilms.entity.Reservation;
import com.locationfilms.entity.User;
import org.springframework.data.mongodb.repository.MongoRepository;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
public interface ReservationRepository extends MongoRepository<Reservation, String> {
    List<Reservation> findByUser(User user);
    
    List<Reservation> findByUser_Id(String userId);
    
    List<Reservation> findByFilm_Id(String FilmId);
}


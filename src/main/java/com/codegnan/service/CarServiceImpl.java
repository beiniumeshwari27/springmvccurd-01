package com.codegnan.service;

import java.util.List;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import com.codegnan.model.Car;
import com.codegnan.repository.CarRepository;

@Service
public class CarServiceImpl implements CarService {

    @Autowired
    private CarRepository repo;

    @Override
    public Car addCar(Car car) {
        return repo.save(car);
    }

    @Override
    public List<Car> getAllCars() {
        return repo.findAll();
    }

    @Override
    public Car getCarById(Long id) {
        return repo.findById(id).orElse(null);
    }

    @Override
    public void deleteCar(Long id) {
        repo.deleteById(id);
    }
}

package com.codegnan.service;

import java.util.List;
import com.codegnan.model.Car;

public interface CarService {
    Car addCar(Car car);
    List<Car> getAllCars();
    Car getCarById(Long id);
    void deleteCar(Long id);
}

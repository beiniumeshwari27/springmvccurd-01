package com.codegnan.controller;

import java.util.List;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.ModelAndView;
import com.codegnan.model.Car;
import com.codegnan.service.CarService;

@Controller
@RequestMapping("/cars")
public class CarController {

    @Autowired
    private CarService service;

    @RequestMapping(method = RequestMethod.GET)
    public ModelAndView listCars() {
        List<Car> cars = service.getAllCars();
        return new ModelAndView("car-list", "cars", cars);
    }

    @RequestMapping(value = "/new", method = RequestMethod.GET)
    public ModelAndView showForm() {
        return new ModelAndView("car-form", "car", new Car());
    }

    @RequestMapping(method = RequestMethod.POST)
    public String saveCar(@ModelAttribute("car") Car car) {
        service.addCar(car);
        return "redirect:/cars";
    }

    @RequestMapping(value = "/edit/{id}", method = RequestMethod.GET)
    public ModelAndView editCar(@PathVariable Long id) {
        Car car = service.getCarById(id);
        return new ModelAndView("car-form", "car", car);
    }

    @RequestMapping(value = "/delete/{id}", method = RequestMethod.GET)
    public String deleteCar(@PathVariable Long id) {
        service.deleteCar(id);
        return "redirect:/cars";
    }
}

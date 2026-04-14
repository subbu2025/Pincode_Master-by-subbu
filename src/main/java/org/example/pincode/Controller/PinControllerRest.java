package org.example.pincode.Controller;

import org.example.pincode.IpincodeServ.ipinServ;
import org.example.pincode.entity.Pincodes;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
public class PinControllerRest {

    @Autowired
    private ipinServ ipinserv;

    @PostMapping("/insert")
    public Pincodes create(@RequestBody Pincodes pin)
    {
    return ipinserv.createid(pin);
    }
    @GetMapping("/{id}")
    public Pincodes getById(@PathVariable long id)
    {
        return ipinserv.getByID(id);
    }
    @GetMapping("/All")
    public List<Pincodes> getAllById()
    {
        return ipinserv.getAll();
    }
   @PutMapping("/update/{id}")
    public Pincodes update(@PathVariable  long id,@RequestBody Pincodes pin)
    {
        return ipinserv.updateById(id,pin);
    }
    @DeleteMapping("/{id}")
    public void deleteById(long id)
    {
        ipinserv.deleteById(id);
    }
}




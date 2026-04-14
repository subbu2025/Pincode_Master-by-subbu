package org.example.pincode.PincodeImpl;

import org.example.pincode.IpincodeServ.ipinServ;
import org.example.pincode.Repo.PincodeRepo;
import org.example.pincode.entity.Pincodes;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;
@Service
public class PincodeImpl implements ipinServ {

    @Autowired
    private PincodeRepo PinRepo;

    @Override
    public Pincodes createid(Pincodes pin) {
        return PinRepo.save(pin);
    }

    @Override
    public Pincodes getByID(Long id) {
        return PinRepo.findById(id).orElse(null);
    }

    @Override
    public List<Pincodes> getAll() {
        return PinRepo.findAll();
    }

    @Override
    public Pincodes updateById(long id, Pincodes pins) {
        Pincodes pin = PinRepo.findById(id).orElse(null);
        pin.setPincode(pins.getPincode());
        pin.setCity(pins.getCity());
        pin.setAreaName(pins.getAreaName());
        pin.setState(pins.getState());
        return PinRepo.save(pin);
    }

    @Override
    public void deleteById(long id) {
        PinRepo.deleteById(id);

    }

    @Override
    public Pincodes save(Pincodes pincode) {
        return PinRepo.save(pincode);
    }
}
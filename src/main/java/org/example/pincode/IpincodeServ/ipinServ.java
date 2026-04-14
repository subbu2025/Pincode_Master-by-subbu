package org.example.pincode.IpincodeServ;

import org.example.pincode.entity.Pincodes;

import java.util.List;

public interface ipinServ {

    public Pincodes createid(Pincodes pin);

    public Pincodes getByID(Long id);
    

    public List<Pincodes> getAll();

    public Pincodes updateById( long id,Pincodes pins);

    public void deleteById(long id);
    public Pincodes save(Pincodes pincode) ;



}

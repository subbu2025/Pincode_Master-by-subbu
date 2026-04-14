package org.example.pincode.Controller;





import java.io.IOException;

import org.example.pincode.IpincodeServ.ipinServ;
import org.example.pincode.entity.Pincodes;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.MediaType;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.validation.BindingResult;
import org.springframework.web.bind.WebDataBinder;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.multipart.MultipartFile;

import jakarta.validation.Valid;

import org.slf4j.Logger;
import org.slf4j.LoggerFactory;


@Controller
@RequestMapping("/pincode")
public class PinControllerMvc {

    private static final Logger log =
            LoggerFactory.getLogger(PinControllerMvc.class);

    @Autowired
    private ipinServ ipinserv;

    @InitBinder
    public void initBinder(WebDataBinder binder) {
        //log.debug("InitBinder called, disallowing field 'image'");
        binder.setDisallowedFields("id","image");
    }

    @GetMapping("/list")
    public String list(Model model) {
        log.info("Fetching all pincodes for list view");
        model.addAttribute("pins", ipinserv.getAll());
        return "list";
    }

    @GetMapping("/save")
    public String newForm(Model model) {
        log.info("Opening new form for adding pincode");
        model.addAttribute("pin", new Pincodes());
        model.addAttribute("mode", "add");
        return "form";
    }

    @GetMapping("/update/{id}")
    public String editForm(@PathVariable Long id, Model model) {
        log.info("Editing pincode with id: {}", id);
        Pincodes pin = ipinserv.getByID(id);
        if (pin == null) {
            log.warn("No pincode found with id: {}", id);
        }
        model.addAttribute("pin", pin);
        return "edit";
    }

    @PostMapping("/add")
    public String addPin(
            @Valid @ModelAttribute("pin") Pincodes pin,
            BindingResult result,
            @RequestParam("image") MultipartFile file,
            Model model) throws IOException {

        log.info("Adding new pincode: {}", pin);
        log.debug("File received: name={}, size={}", file.getOriginalFilename(), file.getSize()); 

        if (file.isEmpty()) {                                                        // 
            result.rejectValue("image", "error.pin", "Image must be uploaded");     
        }

        if (result.hasErrors()) {                                                    
            String errorMsg = result.getFieldError().getDefaultMessage();
            log.warn("Validation failed: {}", errorMsg);
            model.addAttribute("errorMessage", errorMsg);
            model.addAttribute("mode", "add");
            return "form";
        }

        pin.setImage(file.getBytes());
        ipinserv.save(pin);
        log.info("Pincode saved successfully with id: {}", pin.getId());
        return "redirect:/pincode/list";
    }

    @PostMapping("/update/{id}")
    public String updatePin(
            @PathVariable Long id,
            @ModelAttribute("pin") Pincodes pin,
            @RequestParam("image") MultipartFile file,
            Model model) throws IOException {

        log.info("Updating pincode with id: {}", id);

        Pincodes existing = ipinserv.getByID(id);
        if (existing == null) {
            log.error("No existing pincode found with id: {}", id);
            return "redirect:/pincode/list";
        }

        pin.setId(id);

        if (!file.isEmpty()) {
            log.debug("Updating image for pincode id: {}", id);
            pin.setImage(file.getBytes());
        } else {
            log.debug("Retaining existing image for pincode id: {}", id);
            pin.setImage(existing.getImage());
        }

        ipinserv.save(pin);
        log.info("Pincode updated successfully with id: {}", id);
        return "redirect:/pincode/list";
    }

    @PostMapping("/delete/{id}")
    public String delete(@PathVariable Long id) {
        log.info("Deleting pincode with id: {}", id);
        ipinserv.deleteById(id);
        log.info("Pincode deleted successfully with id: {}", id);
        return "redirect:/pincode/list";
    }

    @GetMapping("/image/{id}")
    public ResponseEntity<byte[]> getImage(@PathVariable Long id) {
        log.info("Fetching image for pincode id: {}", id);
        Pincodes pin = ipinserv.getByID(id);
        byte[] image = pin.getImage();
        if (image == null || image.length == 0) {
            log.warn("No image found for pincode id: {}", id);
            return ResponseEntity.notFound().build();
        }
        log.debug("Returning image for pincode id: {}", id);
        return ResponseEntity.ok()
                .contentType(MediaType.IMAGE_JPEG)
                .body(image);
    }
}

package com.restaurant.ex5.controller;

import com.restaurant.ex5.model.Combo;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.multipart.MultipartFile;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import java.io.File;
import java.io.IOException;
import java.util.ArrayList;
import java.util.List;
import java.util.UUID;

@Controller
@RequestMapping("/combo")
public class ComboController {

    private static final List<Combo> comboList = new ArrayList<>();

    @GetMapping
    public String showComboForm(Model model) {
        // Predefined menu items
        List<String> menuItems = List.of(
            "Burger", "Pizza", "Pasta", "Salad", "Soup", 
            "Steak", "Sushi", "Tacos", "Fried Chicken", "Seafood"
        );
        model.addAttribute("menuItems", menuItems);
        return "combo-form";
    }

    @PostMapping("/create")
    public String createCombo(
            @RequestParam("comboName") String comboName,
            @RequestParam(value = "items", required = false) List<String> items,
            @RequestParam("banner") MultipartFile bannerFile,
            RedirectAttributes redirectAttributes) {

        if (items == null || items.size() < 2) {
            redirectAttributes.addFlashAttribute("error", "Combo must have at least 2 items!");
            return "redirect:/combo";
        }

        String bannerPath = null;
        if (!bannerFile.isEmpty()) {
            try {
                String uploadDir = "uploads/";
                File uploadDirectory = new File(uploadDir);
                if (!uploadDirectory.exists()) {
                    uploadDirectory.mkdirs();
                }

                String originalFilename = bannerFile.getOriginalFilename();
                String fileExtension = originalFilename.substring(originalFilename.lastIndexOf("."));
                String uniqueFilename = UUID.randomUUID().toString() + fileExtension;

                File destinationFile = new File(uploadDir + uniqueFilename);
                bannerFile.transferTo(destinationFile);
                bannerPath = uploadDir + uniqueFilename;

            } catch (IOException e) {
                redirectAttributes.addFlashAttribute("error", "Error uploading banner: " + e.getMessage());
                return "redirect:/combo";
            }
        }

        Combo combo = new Combo(comboName, items, bannerPath);
        comboList.add(combo);

        System.out.println("New Combo Created (JSON format):");
        System.out.println(String.format("{\"name\": \"%s\", \"items\": %s, \"bannerPath\": \"%s\"}", 
            combo.getName(), combo.getItemList(), combo.getBannerPath()));

        redirectAttributes.addFlashAttribute("success", "Combo created successfully!");
        redirectAttributes.addFlashAttribute("combo", combo);

        return "redirect:/combo/result";
    }

    @GetMapping("/result")
    public String showResult() {
        return "combo-result";
    }

    @GetMapping("/list")
    @ResponseBody
    public List<Combo> listCombos() {
        return comboList;
    }
}

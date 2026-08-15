const express = require("express");
const router = express.Router();

const BusinessCard = require("../models/BusinessCard");
const { protect } = require("../middleware/authMiddleware");
router.post("/", protect, async (req, res) => {
  try {
    const card = await BusinessCard.create({
      userId: req.user._id,

      designation: req.body.designation,
      company: req.body.company,
      phone: req.body.phone,
      website: req.body.website,
      linkedin: req.body.linkedin,
      portfolio: req.body.portfolio,
      bio: req.body.bio,
    });

    res.status(201).json(card);
  } catch (error) {
    res.status(500).json({
      message: error.message,
    });
  }
});
router.get("/me", protect, async (req, res) => {
  try {
    const card = await BusinessCard.findOne({
      userId: req.user._id,
    });

    if (!card) {
      return res.status(404).json({
        message: "Card not found",
      });
    }

    res.json(card);
  } catch (error) {
    res.status(500).json({
      message: error.message,
    });
  }
});
// Update logged-in user's business card
router.put("/me", protect, async (req, res) => {
  try {
    const card = await BusinessCard.findOne({ userId: req.user._id });

    if (!card) {
      return res.status(404).json({
        message: "Card not found",
      });
    }

    card.designation = req.body.designation;
    card.company = req.body.company;
    card.phone = req.body.phone;
    card.website = req.body.website;
    card.linkedin = req.body.linkedin;
    card.portfolio = req.body.portfolio;
    card.bio = req.body.bio;

    await card.save();

    res.json(card);
  } catch (err) {
    res.status(500).json({
      message: err.message,
    });
  }
});
router.get("/public/:id", async (req, res) => {
  try {
    const card = await BusinessCard.findById(req.params.id);

    if (!card) {
      return res.status(404).json({
        message: "Card not found",
      });
    }

    // Increase profile views
    card.views += 1;
    await card.save();

    res.json(card);
  } catch (error) {
    res.status(500).json({
      message: error.message,
    });
  }
});

router.put("/:id", protect, async (req, res) => {
  try {
    const card = await BusinessCard.findById(req.params.id);

    if (!card) {
      return res.status(404).json({
        message: "Card not found",
      });
    }

    if (card.userId.toString() !== req.user._id.toString()) {
      return res.status(401).json({
        message: "Not authorized",
      });
    }

    const updatedCard = await BusinessCard.findByIdAndUpdate(
      req.params.id,
      req.body,
      {
        new: true,
      }
    );

    res.json(updatedCard);
  } catch (error) {
    res.status(500).json({
      message: error.message,
    });
  }
});

module.exports = router;
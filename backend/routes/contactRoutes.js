const express = require("express");
const router = express.Router();

const Contact = require("../models/Contact");
const BusinessCard = require("../models/BusinessCard");
const { protect } = require("../middleware/authMiddleware");
router.post("/:cardId", protect, async (req, res) => {
  try {
const card = await BusinessCard.findById(req.params.cardId);


if (!card) {
  return res.status(404).json({
    message: "Card not found",
  });
}

    // Prevent users from saving their own card
console.log("Card Owner:", card.userId.toString());
console.log("Logged-in User:", req.user._id.toString());

if (card.userId.toString() === req.user._id.toString()) {
  return res.status(400).json({
    message: "You cannot save your own card",
  });
}
    const existing = await Contact.findOne({
      userId: req.user._id,
      cardId: req.params.cardId,
    });

    if (existing) {
      return res.status(400).json({
        message: "Already saved",
      });
    }

    const contact = await Contact.create({
      userId: req.user._id,
      cardId: req.params.cardId,
    });

    res.status(201).json(contact);
  } catch (error) {
    res.status(500).json({
      message: error.message,
    });
  }
});
router.get("/", protect, async (req, res) => {
  try {
    const contacts = await Contact.find({
      userId: req.user._id,
    }).populate("cardId");

    res.json(contacts);
  } catch (error) {
    res.status(500).json({
      message: error.message,
    });
  }
});
module.exports = router;